/* ==========================================================================
   Sitemap dynamique — uniquement les artistes, sorties et clips du catalogue
   ========================================================================== */

const API_BASE = "https://api.worker.mm-cp.uk";

function slugify(text) {
    return String(text || "")
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, "-")
        .replace(/^-+|-+$/g, "") || "inconnu";
}

function findTrackTitle(release, trackNumber) {
    const tracks = Array.isArray(release?.tracks) ? release.tracks : [];
    const index = Number(trackNumber) - 1;
    const track = index >= 0 ? tracks[index] : null;
    return track?.title || track?.name || null;
}

function escapeXml(value) {
    return String(value ?? "").replace(/[&<>"']/g, (char) => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
    }[char]));
}

async function fetchJson(url) {
    const response = await fetch(url, { cache: "no-store" });
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    return response.json();
}

export async function onRequest(context) {
    if (context.request.method !== "GET" && context.request.method !== "HEAD") {
        return context.next();
    }

    try {
        const [clipsData, releasesData] = await Promise.all([
            fetchJson(`${API_BASE}/api/clips`),
            fetchJson(`${API_BASE}/api/releases`).catch(() => ({ releases: [] }))
        ]);

        const releasesById = new Map(
            (Array.isArray(releasesData.releases) ? releasesData.releases : [])
                .map((release) => [Number(release.id), release])
        );
        const rawClips = Array.isArray(clipsData.clips) ? clipsData.clips : [];
        const artistPaths = new Set();
        const releasePaths = new Set();
        const clipPaths = new Set();
        const videos = new Map();

        for (const clip of rawClips) {
            if (clip.statut !== "en ligne") continue;
            const release = releasesById.get(Number(clip.release_id));
            const sortie = release?.title || `Sortie #${clip.release_id}`;
            const artiste = release?.artist_name || release?.artistName || "Morgann Music CP";
            const titre = findTrackTitle(release, clip.track_number) || sortie;
            const artistSlug = slugify(artiste);
            const releaseSlug = slugify(sortie);
            const trackSlug = slugify(titre);
            const releasePath = `/${artistSlug}/${releaseSlug}/`;

            artistPaths.add(`/${artistSlug}/`);
            releasePaths.add(releasePath);
            const clipPath = `${releasePath}${trackSlug}/?clip=${encodeURIComponent(clip.id)}`;
            clipPaths.add(clipPath);

            const thumbnail = clip.thumbnail || release?.coverUrl || release?.cover_url;
            if (thumbnail && clip.url_video) {
                videos.set(clipPath, `
    <video:video>
      <video:thumbnail_loc>${escapeXml(thumbnail)}</video:thumbnail_loc>
      <video:title>${escapeXml(`${titre} de ${artiste} sur Morgann Music Clips`)}</video:title>
      <video:description>${escapeXml(`Découvrez ${titre} de ${artiste} sur Morgann Music Clips | Distribué par Morgann Music CP | Tous les droits sont réservés à ${artiste}`)}</video:description>
      <video:content_loc>${escapeXml(clip.url_video)}</video:content_loc>
    </video:video>`);
            }
        }

        const origin = new URL(context.request.url).origin;
        const paths = [...artistPaths, ...releasePaths, ...clipPaths];
        const urls = paths.map((path) => {
            const loc = escapeXml(new URL(path, origin).toString());
            return `  <url>\n    <loc>${loc}</loc>${videos.get(path) || ""}\n  </url>`;
        });
        const body = `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:video="http://www.google.com/schemas/sitemap-video/1.1">\n${urls.join("\n")}\n</urlset>`;

        return new Response(context.request.method === "HEAD" ? null : body, {
            headers: {
                "Content-Type": "application/xml; charset=utf-8",
                "Cache-Control": "no-store"
            }
        });
    } catch (error) {
        console.error("[Morgann Music Clips] Erreur sitemap :", error);
        return new Response("Impossible de générer le sitemap.", {
            status: 502,
            headers: { "Content-Type": "text/plain; charset=utf-8" }
        });
    }
}
