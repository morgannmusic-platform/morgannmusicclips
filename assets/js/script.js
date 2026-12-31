/* ==========================================================================
   Morgann Music Clips — Helpers globaux & Catalogue (api.worker.mm-cp.uk)
   ========================================================================== */

const API_BASE = "https://api.worker.mm-cp.uk";
const FALLBACK_CLIP_IMG = "https://clips.morgannmusic.uk/assets/img/icon.png";
const FALLBACK_ARTIST_IMG = "https://clips.morgannmusic.uk/assets/img/icon.png";

function esc(value) {
    return String(value ?? "").replace(/[&<>"']/g, (ch) => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
    }[ch]));
}

function slugify(text) {
    return String(text || "")
        .normalize("NFD")
        .replace(/[\u0300-\u036f]/g, "")
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, "-")
        .replace(/^-+|-+$/g, "") || "inconnu";
}

function segments() {
    return window.location.pathname
        .replace(/\.html$/i, "")
        .split("/")
        .filter(Boolean)
        .map((s) => slugify(decodeURIComponent(s)));
}

function resolveClipMediaUrl(url, fallback = "") {
    if (!url) return fallback;
    const raw = String(url).trim();
    if (!raw) return fallback;
    if (raw.startsWith("http://") || raw.startsWith("https://")) return raw;
    if (raw.startsWith("/")) return `${API_BASE}${raw}`;
    return `${API_BASE}/api/files/${encodeURIComponent(raw)}`;
}

function findTrackTitle(release, trackNumber) {
    const tracks = Array.isArray(release?.tracks) ? release.tracks : [];
    const index = Number(trackNumber) - 1;
    const track = index >= 0 ? tracks[index] : null;
    if (!track) return null;
    return track.title || track.name || null;
}

let _clipsCachePromise = null;

async function chargerClips(force = false) {
    if (_clipsCachePromise && !force) return _clipsCachePromise;

    _clipsCachePromise = (async () => {
        const [clipsRes, releasesRes] = await Promise.all([
            fetch(`${API_BASE}/api/clips`, { cache: "no-store" }),
            fetch(`${API_BASE}/api/releases`, { cache: "no-store" }).catch(() => null)
        ]);

        if (!clipsRes.ok) throw new Error(`Clips HTTP ${clipsRes.status}`);

        const clipsData = await clipsRes.json();
        const releasesData = releasesRes?.ok ? await releasesRes.json() : { releases: [] };

        const releasesById = new Map(
            (Array.isArray(releasesData.releases) ? releasesData.releases : []).map((r) => [Number(r.id), r])
        );

        const rawClips = Array.isArray(clipsData.clips) ? clipsData.clips : [];

        return rawClips.map((c) => {
            const release = releasesById.get(Number(c.release_id));
            const sortie = release?.title || `Sortie #${c.release_id}`;
            const artiste = release?.artist_name || release?.artistName || "Morgann Music CP";
            const titre = findTrackTitle(release, c.track_number) || sortie;

            const artistSlug = slugify(artiste);
            const releaseSlug = slugify(sortie);
            const trackSlug = slugify(titre);

            const cover = resolveClipMediaUrl(
                c.thumbnail || c.thumbnail_url || c.thumbnailUrl || release?.coverUrl || release?.cover_url,
                FALLBACK_CLIP_IMG
            );

            return {
                id: c.id,
                releaseId: c.release_id,
                track_number: Number(c.track_number) || 1,
                titre,
                sortie,
                artiste,
                artistSlug,
                releaseSlug,
                trackSlug,
                sortieUrl: `/${artistSlug}/${releaseSlug}/`,
                url: `/${artistSlug}/${releaseSlug}/${trackSlug}/`,
                cover,
                url_video: resolveClipMediaUrl(c.url_video, ""),
                category: c.category || "",
                credits: c.credits || "",
                statut: c.statut || "en attente",
                date: c.created_at || c.date || ""
            };
        });
    })();

    return _clipsCachePromise;
}

function carteClip(clip) {
    return `
        <a class="clip-card" href="${esc(clip.url)}?clip=${encodeURIComponent(clip.id)}">
            <div class="clip-thumb">
                <img src="${esc(clip.cover)}" alt="Clip officiel — ${esc(clip.titre)}" loading="lazy" decoding="async"
                    onerror="this.src='${FALLBACK_CLIP_IMG}'">
            </div>
            <div class="clip-info">
                <div class="clip-title">${esc(clip.titre)}</div>
                <div class="clip-artist">${esc(clip.artiste)}</div>
            </div>
        </a>
    `;
}

(() => {
    "use strict";

    const tracksGrid = document.getElementById("tracks-grid");
    const artistsGrid = document.getElementById("artists-grid");
    const searchInput = document.getElementById("search-input");
    const emptyState = document.getElementById("empty-state");

    // Ne s'exécute que sur la page d'accueil
    if (!tracksGrid && !artistsGrid) return;

    let allClips = [];
    let allArtists = [];

    function normalize(value) {
        return String(value ?? "")
            .toLowerCase()
            .normalize("NFD")
            .replace(/[\u0300-\u036f]/g, "")
            .trim();
    }

    function renderClips(clips) {
        if (!tracksGrid) return;
        tracksGrid.innerHTML = clips.map(carteClip).join("");
        if (emptyState) emptyState.hidden = clips.length > 0;
    }

    function renderArtists(artists) {
        if (!artistsGrid) return;
        artistsGrid.innerHTML = artists.map((artist) => `
            <a class="artist-card" href="/${esc(slugify(artist.name))}/">
                <img class="artist-avatar" src="${esc(artist.avatar)}" alt="${esc(artist.name)}" loading="lazy" decoding="async"
                    onerror="this.src='${FALLBACK_ARTIST_IMG}'">
                <span class="artist-name">${esc(artist.name)}</span>
            </a>
        `).join("");
    }

    function filterCatalog(query) {
        const q = normalize(query);
        if (!q) {
            renderClips(allClips);
            renderArtists(allArtists);
            return;
        }

        const matchedClips = allClips.filter((clip) =>
            normalize(`${clip.titre} ${clip.sortie} ${clip.artiste} ${clip.category} ${clip.credits}`).includes(q)
        );
        const matchedArtists = allArtists.filter((artist) =>
            normalize(`${artist.name} ${artist.bio}`).includes(q)
        );

        renderClips(matchedClips);
        renderArtists(matchedArtists);
    }

    async function loadHome() {
        try {
            const [clips, artistsRes] = await Promise.all([
                chargerClips(),
                fetch(`${API_BASE}/api/artists`, { cache: "no-store" }).then((r) => r.json()).catch(() => ({ artists: [] }))
            ]);

            allClips = clips;
            allArtists = (Array.isArray(artistsRes.artists) ? artistsRes.artists : []).map((a) => ({
                id: a.id,
                name: a.name || "Artiste",
                bio: a.bio || a.biographie || "",
                avatar: resolveClipMediaUrl(a.photo || a.logoUrl || a.bannerUrl, FALLBACK_ARTIST_IMG)
            }));

            renderClips(allClips);
            renderArtists(allArtists);
        } catch (err) {
            console.error("[Morgann Music Clips] Erreur API :", err);
            if (emptyState) {
                emptyState.textContent = "Impossible de charger les clips depuis l'API.";
                emptyState.hidden = false;
            }
        }
    }

    let searchTimer = null;
    searchInput?.addEventListener("input", (e) => {
        clearTimeout(searchTimer);
        const value = e.target.value;
        searchTimer = setTimeout(() => filterCatalog(value), 90);
    });

    searchInput?.addEventListener("keydown", (e) => {
        if (e.key === "Escape") {
            searchInput.value = "";
            filterCatalog("");
        }
    });

    loadHome();
})();