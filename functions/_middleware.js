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

export async function onRequest(context) {
    if (context.request.method !== "GET" && context.request.method !== "HEAD") {
        return context.next();
    }

    const url = new URL(context.request.url);
    const pathname = url.pathname;

    if (pathname === "/" || /\.[a-z0-9]+$/i.test(pathname)) {
        return context.next();
    }

    const parts = pathname.split("/").filter(Boolean);
    if (parts.length === 0 || RESERVED_PREFIXES.has(parts[0].toLowerCase())) {
        return context.next();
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