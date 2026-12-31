/* ==========================================================================
   Cloudflare Pages Functions — Routage propre Morgann Music Clips
   /:artiste/                  -> /_artiste.tpl
   /:artiste/:sortie/          -> /_sortie.tpl
   /:artiste/:sortie/:piste/   -> /_clip.tpl
   ========================================================================== */

const RESERVED_PREFIXES = new Set([
    "assets",
    "api",
    "favicon.ico",
    "robots.txt",
    "sitemap.xml",
    "manifest.json",
    "index",
    "artiste",
    "sortie",
    "clip"
]);

const TEMPLATES = {
    1: "/_artiste.tpl",
    2: "/_sortie.tpl",
    3: "/_clip.tpl"
};

const API_BASE = "https://api.worker.mm-cp.uk";
const SITE_NAME = "Morgann Music Clips";
const DEFAULT_IMAGE = "https://mm-cp.uk/assets/img/icons/sombre.png";

/* Robots, aperçus de liens et IA (même principe que Link et Play) */
const BOT_RE = /bot|crawler|spider|facebookexternalhit|meta-external|whatsapp|pinterest|telegram|opengraph|embedly|vkshare|lighthouse|google|inspector|preview|scraper|curl|wget|chatgpt|oai-search|claude-user|anthropic|perplexity|gemini|mistralai|duckassist|cohere|bytespider/i;

function wantsSsr(request, url) {
    if (url.searchParams.has("ssr") || url.searchParams.has("debug_og")) return true; // test : ?ssr=1
    const ua = request.headers.get("User-Agent") || "";
    return !ua.startsWith("Mozilla/") || BOT_RE.test(ua);
}

/* Doit rester identique à sitemap.xml.js, sinon les URL ne correspondent plus */
function slugify(text) {
    return String(text || "")
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, "-")
        .replace(/^-+|-+$/g, "") || "inconnu";
}

function escapeHtml(value) {
    return String(value ?? "").replace(/[&<>"']/g, (c) => ({
        "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;"
    }[c]));
}

async function fetchJson(path) {
    const response = await fetch(`${API_BASE}${path}`);
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    return response.json();
}

/* Date d'envoi au format attendu par Google. Si la base n'en a pas, on reprend
   l'horodatage du nom de fichier (clips/<uid>_<Date.now()>_xxxxx.mp4) */
function uploadDate(clip) {
    const stamp = /_(\d{13})_[a-z0-9]+\.[a-z0-9]+$/i.exec(clip.url_video || "")?.[1];
    for (const value of [clip.created_at, stamp && Number(stamp), clip.updated_at]) {
        if (!value) continue;
        let text = typeof value === "string" ? value.replace(" ", "T") : value;
        if (typeof text === "string" && !/(Z|[+-]\d\d:?\d\d)$/.test(text)) text += "Z";
        const date = new Date(text);
        if (!isNaN(date)) return date.toISOString();
    }
    return undefined;
}

/* Titre et description des sorties et des clips (identiques dans sitemap.xml.js) */
const pageTitle = (name, artist) => `${name} de ${artist} sur ${SITE_NAME}`;
const pageDescription = (name, artist) =>
    `Découvrez ${pageTitle(name, artist)} | Distribué par Morgann Music CP | Tous les droits sont réservés à ${artist}`;

/* Clips en ligne, reliés à leur sortie */
async function loadCatalog() {
    const [clipsData, releasesData] = await Promise.all([
        fetchJson("/api/clips"),
        fetchJson("/api/releases")
    ]);
    const releases = new Map((releasesData.releases || []).map((r) => [Number(r.id), r]));

    return (clipsData.clips || []).flatMap((clip) => {
        const release = releases.get(Number(clip.release_id));
        if (clip.statut !== "en ligne" || !release) return [];

        const artist = release.artist_name || release.artistName || "Morgann Music CP";
        const releaseTitle = release.title || `Sortie #${clip.release_id}`;
        const track = release.tracks?.[Number(clip.track_number) - 1];
        const title = track?.title || track?.name || releaseTitle;
        const artistPath = `/${slugify(artist)}/`;
        const releasePath = `${artistPath}${slugify(releaseTitle)}/`;

        return [{
            ...clip,
            artist,
            releaseTitle,
            title,
            cover: release.coverUrl || release.cover_url || "",
            artistPath,
            releasePath,
            trackSlug: slugify(title),
            path: `${releasePath}${slugify(title)}/?clip=${encodeURIComponent(clip.id)}`
        }];
    });
}

/* Contenu de la page selon l'URL ; null = inconnu */
function describePage(parts, clips, url) {
    const [artistSlug, releaseSlug, trackSlug] = parts.map((p) => p.toLowerCase());
    const link = (href, label) => `<li><a href="${escapeHtml(href)}">${escapeHtml(label)}</a></li>`;
    const list = (items) => `<ul>${[...new Map(items)].map(([h, l]) => link(h, l)).join("")}</ul>`;

    if (!parts.length) {
        return {
            type: "website",
            title: SITE_NAME,
            description: "Les clips musicaux des artistes distribués par Morgann Music CP.",
            image: DEFAULT_IMAGE,
            path: "/",
            body: list(clips.map((c) => [c.path, `${c.title} - ${c.artist}`])),
            schema: { "@type": "WebSite", name: SITE_NAME }
        };
    }

    let found = clips.filter((c) => c.artistPath === `/${artistSlug}/`);
    if (releaseSlug) found = found.filter((c) => c.releasePath === `/${artistSlug}/${releaseSlug}/`);
    if (trackSlug) found = found.filter((c) => c.trackSlug === trackSlug);
    if (!found.length) return null;

    const clip = found.find((c) => String(c.id) === url.searchParams.get("clip")) || found[0];
    const image = clip.thumbnail || clip.cover || DEFAULT_IMAGE;

    if (parts.length === 1) {
        return {
            type: "profile",
            title: `Clips de ${clip.artist} sur ${SITE_NAME}`,
            description: `Regardez les clips de ${clip.artist} sur ${SITE_NAME}.`,
            image,
            path: clip.artistPath,
            body: list(found.map((c) => [c.path, c.title])),
            schema: { "@type": "MusicGroup", name: clip.artist }
        };
    }

    if (parts.length === 2) {
        return {
            type: "website",
            title: pageTitle(clip.releaseTitle, clip.artist),
            description: pageDescription(clip.releaseTitle, clip.artist),
            image: clip.cover || image,
            path: clip.releasePath,
            body: list(found.map((c) => [c.path, c.title])),
            schema: { "@type": "CollectionPage", name: clip.releaseTitle }
        };
    }

    const description = pageDescription(clip.title, clip.artist);
    return {
        type: "video.other",
        title: pageTitle(clip.title, clip.artist),
        description,
        image,
        video: clip.url_video,
        path: clip.path,
        body: `<p>Artiste : <a href="${escapeHtml(clip.artistPath)}">${escapeHtml(clip.artist)}</a></p>
<p>Sortie : <a href="${escapeHtml(clip.releasePath)}">${escapeHtml(clip.releaseTitle)}</a></p>
${clip.category ? `<p>Catégorie : ${escapeHtml(clip.category)}</p>` : ""}
${clip.credits ? `<p>Crédits : ${escapeHtml(clip.credits)}</p>` : ""}`,
        schema: {
            "@type": "VideoObject",
            name: clip.title,
            description,
            thumbnailUrl: image,
            contentUrl: clip.url_video || undefined,
            uploadDate: uploadDate(clip)
        }
    };
}

function renderPage(page, origin, method) {
    const pageUrl = new URL(page.path, origin).toString();
    const title = escapeHtml(page.title);
    const description = escapeHtml(page.description);
    const image = escapeHtml(page.image);
    const jsonLd = JSON.stringify({ "@context": "https://schema.org", ...page.schema, url: pageUrl })
        .replace(/</g, "\\u003c");
    const video = page.video ? `
<meta property="og:video" content="${escapeHtml(page.video)}">
<meta property="og:video:secure_url" content="${escapeHtml(page.video)}">` : "";

    const html = `<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>${title}</title>
<meta name="description" content="${description}">
<meta name="robots" content="index, follow, max-image-preview:large">
<link rel="canonical" href="${escapeHtml(pageUrl)}">
<meta property="og:type" content="${page.type}">
<meta property="og:title" content="${title}">
<meta property="og:description" content="${description}">
<meta property="og:image" content="${image}">
<meta property="og:image:alt" content="${title}">
<meta property="og:url" content="${escapeHtml(pageUrl)}">
<meta property="og:site_name" content="${SITE_NAME}">
<meta property="og:locale" content="fr_FR">${video}
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="${title}">
<meta name="twitter:description" content="${description}">
<meta name="twitter:image" content="${image}">
<script type="application/ld+json">${jsonLd}</script>
</head>
<body>
<main>
<h1>${title}</h1>
<p>${description}</p>
${page.video
    ? `<video src="${escapeHtml(page.video)}" poster="${image}" controls preload="metadata" width="1280" height="720" style="max-width:100%;height:auto"></video>`
    : `<img src="${image}" alt="${title}" style="max-width:480px">`}
${page.body}
</main>
</body>
</html>`;

    return new Response(method === "HEAD" ? null : html, {
        headers: {
            "Content-Type": "text/html; charset=utf-8",
            "Cache-Control": "no-store",
            "Vary": "User-Agent"
        }
    });
}

export async function onRequest(context) {
    if (context.request.method !== "GET" && context.request.method !== "HEAD") {
        return context.next();
    }

    const url = new URL(context.request.url);
    const pathname = url.pathname;

    if (/\.[a-z0-9]+$/i.test(pathname)) {
        return context.next();
    }

    const parts = pathname.split("/").filter(Boolean);
    if (parts.length > 3 || (parts.length && RESERVED_PREFIXES.has(parts[0].toLowerCase()))) {
        return context.next();
    }

    // Robots : page complète générée côté serveur. Visiteurs : page habituelle.
    if (wantsSsr(context.request, url)) {
        try {
            const page = describePage(parts, await loadCatalog(), url);
            if (page) return renderPage(page, url.origin, context.request.method);
        } catch (error) {
            console.error("[Morgann Music Clips] Erreur SSR :", error);
        }
    }

    const targetPath = TEMPLATES[parts.length];
    if (!targetPath) {
        return context.next();
    }

    const targetUrl = new URL(targetPath, url.origin);
    targetUrl.search = url.search;

    const assetRes = await context.env.ASSETS.fetch(
        new Request(targetUrl.toString(), {
            method: "GET",
            headers: context.request.headers
        })
    );

    const headers = new Headers(assetRes.headers);
    headers.set("Content-Type", "text/html; charset=utf-8");

    return new Response(assetRes.body, {
        status: assetRes.status,
        statusText: assetRes.statusText,
        headers
    });
}