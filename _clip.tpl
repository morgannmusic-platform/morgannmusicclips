<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Clip — Morgann Music Clips</title>
    <meta name="description" id="metaDesc"
        content="Regardez les clips officiels des artistes distribués par Morgann Music CP.">
    <link rel="canonical" id="canonicalLink" href="https://clips.morgannmusic.uk/">
    <link rel="icon" href="/favicon.ico" sizes="any">
    <link rel="icon" type="image/svg+xml" href="/assets/img/logo.svg">
    <link rel="apple-touch-icon" href="/assets/img/apple-touch-icon.png">

    <meta property="og:title" id="metaOgTitle" content="Piste — Morgann Music Clips">
    <meta property="og:description" id="metaOgDesc"
        content="Regardez les clips officiels des artistes distribués par Morgann Music CP.">
    <meta property="og:image" id="metaOgImage" content="https://clips.morgannmusic.uk/assets/img/logo-txt.png">
    <meta property="og:type" content="video.other">
    <meta property="og:site_name" content="Morgann Music Clips">

    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" id="metaTwitterTitle" content="Piste — Morgann Music Clips">
    <meta name="twitter:description" id="metaTwitterDesc"
        content="Regardez les clips officiels des artistes distribués par Morgann Music CP.">
    <meta name="twitter:image" id="metaTwitterImage" content="https://clips.morgannmusic.uk/assets/img/logo-txt.png">

    <script type="application/ld+json" id="schemaOrgData"></script>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="/assets/navbar/navbar.css">
    <link rel="stylesheet" href="/assets/css/style.css">

    <style>
        body {
            position: relative;
            overflow-x: hidden;
        }

        .flipped-backdrop {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100vh;
            z-index: -1;
            pointer-events: none;
            overflow: hidden;
        }

        .flipped-backdrop-layer {
            position: absolute;
            top: 0;
            left: -5%;
            width: 110%;
            height: 92vh;
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            transform: scaleY(-1) scale(1.12);
            filter: blur(54px) saturate(140%) brightness(1.12);
            opacity: 0.42;
            -webkit-mask-image: linear-gradient(to top,
                    rgba(0, 0, 0, 0.95) 0%,
                    rgba(0, 0, 0, 0.72) 38%,
                    rgba(0, 0, 0, 0.25) 72%,
                    rgba(0, 0, 0, 0) 100%);
            mask-image: linear-gradient(to top,
                    rgba(0, 0, 0, 0.95) 0%,
                    rgba(0, 0, 0, 0.72) 38%,
                    rgba(0, 0, 0, 0.25) 72%,
                    rgba(0, 0, 0, 0) 100%);
            transition: opacity 0.5s ease;
        }

        .release-page-wrapper {
            width: 100%;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .clip-main {
            width: 100%;
            max-width: 960px;
            padding: 32px 20px 80px;
            display: flex;
            flex-direction: column;
            gap: 22px;
        }

        .mm-player {
            position: relative;
            width: 100%;
            aspect-ratio: 16 / 9;
            border-radius: 24px;
            overflow: hidden;
            background: #07080b;
            border: 1px solid rgba(255, 255, 255, 0.16);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.38);
            user-select: none;
        }

        .mm-player video {
            width: 100%;
            height: 100%;
            display: block;
            object-fit: cover;
            cursor: pointer;
        }

        .mm-player-poster {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            pointer-events: none;
            transition: opacity 0.35s ease;
        }

        .mm-player.is-playing .mm-player-poster,
        .mm-player.has-started .mm-player-poster {
            opacity: 0;
        }

        .mm-player-center {
            position: absolute;
            inset: 0;
            display: grid;
            place-items: center;
            pointer-events: none;
            transition: opacity 0.25s ease;
            transform: translateZ(0);
            z-index: 3;
        }

        .mm-player.is-playing:not(.is-controls-visible) .mm-player-center {
            opacity: 0;
        }

        /* Liquid Glass strictement identique entre le bouton central et la barre du bas */
        .mm-play-fab,
        .mm-player-controls {
            background: rgba(14, 15, 20, 0.28) !important;
            backdrop-filter: var(--lg-filtre, blur(20px) saturate(165%)) !important;
            -webkit-backdrop-filter: var(--lg-filtre, blur(20px) saturate(165%)) !important;
            border: 1px solid rgba(255, 255, 255, 0.2) !important;
            box-shadow: 0 14px 36px rgba(0, 0, 0, 0.32) !important;
        }

        .mm-play-fab {
            width: 78px;
            height: 78px;
            border-radius: 50%;
            color: #fff;
            display: grid;
            place-items: center;
            cursor: pointer;
            pointer-events: auto;
            transition: transform 0.22s cubic-bezier(0.22, 1, 0.36, 1), background 0.2s ease;
        }

        .mm-play-fab:hover {
            transform: scale(1.07);
            background: rgba(255, 255, 255, 0.16) !important;
        }

        .mm-play-fab:active {
            transform: scale(0.95);
        }

        .mm-player-controls {
            position: absolute;
            left: 14px;
            right: 14px;
            bottom: 14px;
            padding: 12px 14px;
            border-radius: 20px;
            display: flex;
            flex-direction: column;
            gap: 10px;
            opacity: 1;
            transform: translateY(0);
            transition: opacity 0.25s ease, transform 0.25s ease;
            z-index: 4;
        }

        .mm-player.is-playing:not(.is-controls-visible) .mm-player-controls {
            opacity: 0;
            transform: translateY(10px);
            pointer-events: none;
        }

        /* Morphing animé Play <-> Pause (taille agrandie) */
        .mm-pp-icon {
            position: relative;
            width: 34px;
            height: 34px;
            display: block;
        }

        .mm-btn .mm-pp-icon {
            width: 22px;
            height: 22px;
        }

        .mm-pp-icon .pp-play,
        .mm-pp-icon .pp-pause {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            transform-origin: center;
            transition:
                transform 0.32s cubic-bezier(0.34, 1.56, 0.64, 1),
                opacity 0.22s ease;
        }

        /* État Play (vidéo en pause) */
        .mm-pp-icon .pp-play {
            opacity: 1;
            transform: scale(1) rotate(0deg);
        }

        .mm-pp-icon .pp-pause {
            opacity: 0;
            transform: scale(0.45) rotate(-90deg);
        }

        /* État Pause (vidéo en lecture) */
        .mm-player.is-playing .mm-pp-icon .pp-play {
            opacity: 0;
            transform: scale(0.45) rotate(90deg);
        }

        .mm-player.is-playing .mm-pp-icon .pp-pause {
            opacity: 1;
            transform: scale(1) rotate(0deg);
        }

        @media (prefers-reduced-motion: reduce) {
            .mm-pp-icon .pp-play,
            .mm-pp-icon .pp-pause,
            .mm-play-fab {
                transition: none;
            }
        }

        .mm-timeline {
            position: relative;
            height: 18px;
            display: flex;
            align-items: center;
            cursor: pointer;
            touch-action: none;
        }

        .mm-timeline-track {
            position: relative;
            width: 100%;
            height: 5px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.22);
            overflow: hidden;
            transition: height 0.16s ease;
        }

        .mm-timeline:hover .mm-timeline-track,
        .mm-timeline.is-dragging .mm-timeline-track {
            height: 7px;
        }

        .mm-timeline-buffer {
            position: absolute;
            inset: 0 auto 0 0;
            width: 0%;
            background: rgba(255, 255, 255, 0.32);
        }

        .mm-timeline-fill {
            position: relative;
            height: 100%;
            width: 0%;
            border-radius: 999px;
            background: linear-gradient(90deg, var(--accent-lime, #d9ff8f), var(--accent-pink, #fc8fb0));
        }

        .mm-timeline-thumb {
            position: absolute;
            top: 50%;
            left: 0%;
            width: 14px;
            height: 14px;
            border-radius: 50%;
            background: #fff;
            transform: translate(-50%, -50%) scale(0.85);
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.45);
            transition: transform 0.16s ease;
            pointer-events: none;
        }

        .mm-timeline:hover .mm-timeline-thumb,
        .mm-timeline.is-dragging .mm-timeline-thumb {
            transform: translate(-50%, -50%) scale(1.1);
        }

        .mm-controls-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }

        .mm-controls-group {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .mm-btn {
            width: 36px;
            height: 36px;
            border-radius: 12px;
            border: 1px solid transparent;
            background: transparent;
            color: #fff;
            display: grid;
            place-items: center;
            cursor: pointer;
            transition: background 0.18s ease, border-color 0.18s ease;
        }

        .mm-btn:hover {
            background: rgba(255, 255, 255, 0.14);
            border-color: rgba(255, 255, 255, 0.18);
        }

        .mm-btn svg {
            width: 19px;
            height: 19px;
        }

        .mm-time {
            font-size: 0.8rem;
            font-weight: 600;
            color: rgba(255, 255, 255, 0.9);
            font-variant-numeric: tabular-nums;
            margin-left: 4px;
            white-space: nowrap;
        }

        .mm-volume-wrap {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .mm-volume-slider {
            -webkit-appearance: none;
            appearance: none;
            width: 76px;
            height: 4px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.28);
            cursor: pointer;
        }

        .mm-volume-slider::-webkit-slider-thumb {
            -webkit-appearance: none;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #fff;
            box-shadow: 0 1px 6px rgba(0, 0, 0, 0.4);
        }

        .mm-speed-btn {
            padding: 0 10px;
            height: 32px;
            border-radius: 10px;
            border: 1px solid rgba(255, 255, 255, 0.18);
            background: rgba(255, 255, 255, 0.1);
            color: #fff;
            font-family: inherit;
            font-size: 0.78rem;
            font-weight: 700;
            cursor: pointer;
        }

        .mm-speed-btn:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        @media (max-width: 640px) {
            .mm-volume-wrap {
                display: none;
            }

            .mm-play-fab {
                width: 66px;
                height: 66px;
            }

            .mm-pp-icon {
                width: 30px;
                height: 30px;
            }
        }

        .track-title {
            font-size: clamp(1.75rem, 4vw, 2.45rem);
            font-weight: 800;
            color: var(--text-primary);
            line-height: 1.15;
            letter-spacing: -0.03em;
            margin: 0;
        }

        .track-sub-links {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: flex-start;
            gap: 8px;
            margin: 0;
            font-size: 1rem;
            font-weight: 700;
            color: var(--text-secondary);
        }

        .track-sub-links a {
            color: var(--text-secondary);
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .track-sub-links a:hover {
            color: var(--text-primary);
            text-decoration: underline;
        }

        .hero-actions-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: flex-start;
            gap: 12px;
        }

        .mm-link-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 13px 22px;
            border-radius: 999px;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.92rem;
            color: #111215;
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            box-shadow: 0 8px 22px rgba(252, 143, 176, 0.28);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            border: none;
            cursor: pointer;
            font-family: inherit;
        }

        .mm-link-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(252, 143, 176, 0.4);
        }

        .mm-play-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 9px;
            padding: 13px 22px;
            border-radius: 999px;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.92rem;
            color: var(--text-primary);
            background: var(--bg-card);
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
            border: 1px solid var(--border-color);
            box-shadow: var(--shadow-soft);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .mm-play-btn:hover {
            transform: translateY(-2px);
            background: var(--bg-card-hover);
        }

        .lyrics-card {
            background: var(--bg-card);
            backdrop-filter: blur(22px) saturate(160%);
            -webkit-backdrop-filter: blur(22px) saturate(160%);
            border: 1px solid var(--border-color);
            border-radius: 26px;
            padding: 26px 28px;
            box-shadow: var(--shadow-soft);
        }

        .lyrics-card-header {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 16px;
            padding-bottom: 14px;
            border-bottom: 1px solid var(--border-color);
        }

        .lyrics-card-header h2 {
            font-size: 1.18rem;
            font-weight: 800;
            color: var(--text-primary);
            letter-spacing: -0.02em;
        }

        .credits {
            white-space: pre-wrap;
            word-break: break-word;
            line-height: 1.7;
            color: var(--text-primary);
        }

        .clip-details-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 16px 24px;
        }

        .clip-detail {
            min-width: 0;
        }

        .clip-detail-wide {
            grid-column: 1 / -1;
        }

        .clip-detail dt {
            margin-bottom: 4px;
            color: var(--text-muted);
            font-size: 0.76rem;
            font-weight: 700;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }

        .clip-detail dd {
            margin: 0;
            color: var(--text-primary);
            line-height: 1.6;
            white-space: pre-wrap;
            word-break: break-word;
        }

        .clip-detail dd a {
            color: inherit;
        }

        @media (max-width: 640px) {
            .clip-details-grid {
                grid-template-columns: 1fr;
            }

            .clip-detail-wide {
                grid-column: auto;
            }
        }

        .state-box {
            padding: 90px 20px;
            text-align: center;
            color: var(--text-secondary);
            font-weight: 600;
            font-size: 1rem;
        }
    </style>
</head>

<body>
    <div class="flipped-backdrop" id="flippedBackdrop" hidden>
        <div class="flipped-backdrop-layer" id="flippedBackdropLayer"></div>
    </div>
    <div id="navbar-root"></div>
    <div class="release-page-wrapper" id="page">
        <div class="state-box">Chargement...</div>
    </div>
    <footer class="footer">
        <p>&copy; 2026 Morgann Music Platforms — Morgann Music Clips</p>
    </footer>

    <script src="/assets/navbar/navbar.js"></script>
    <script src="/assets/js/script.js"></script>
    <script>
        const MM_PLAY_PAUSE_MARKUP = `
            <span class="mm-pp-icon" aria-hidden="true">
                <svg class="pp-play" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M7.5 5.2a1 1 0 0 1 1.52-.85l10.2 6.8a1 1 0 0 1 0 1.7l-10.2 6.8A1 1 0 0 1 7.5 18.8V5.2Z"/>
                </svg>
                <svg class="pp-pause" viewBox="0 0 24 24" fill="currentColor">
                    <rect x="6" y="5" width="4.2" height="14" rx="1.4"/>
                    <rect x="13.8" y="5" width="4.2" height="14" rx="1.4"/>
                </svg>
            </span>
        `;

        const MM_ICONS = {
            back10: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M3 12a9 9 0 1 0 2.64-6.36L3 8"/><path d="M3 3v5h5"/><text x="12" y="15.3" text-anchor="middle" fill="currentColor" stroke="none" font-size="7.2" font-weight="700">10</text></svg>`,
            fwd10: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 12a9 9 0 1 1-2.64-6.36L21 8"/><path d="M21 3v5h-5"/><text x="12" y="15.3" text-anchor="middle" fill="currentColor" stroke="none" font-size="7.2" font-weight="700">10</text></svg>`,
            volHigh: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M11 5 6 9H3v6h3l5 4V5Z"/><path d="M15.5 8.5a5 5 0 0 1 0 7"/><path d="M18.8 5.8a9 9 0 0 1 0 12.4"/></svg>`,
            volMute: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M11 5 6 9H3v6h3l5 4V5Z"/><path d="m22 9-6 6"/><path d="m16 9 6 6"/></svg>`,
            pip: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="2.5" y="5" width="19" height="14" rx="2.5"/><rect x="11.5" y="11.5" width="8" height="5.5" rx="1.2" fill="currentColor" stroke="none"/></svg>`,
            expand: `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 3H5a2 2 0 0 0-2 2v3"/><path d="M16 3h3a2 2 0 0 1 2 2v3"/><path d="M8 21H5a2 2 0 0 1-2-2v-3"/><path d="M16 21h3a2 2 0 0 0 2-2v-3"/></svg>`
        };

        function fmtTime(sec) {
            if (!Number.isFinite(sec) || sec < 0) return "0:00";
            const m = Math.floor(sec / 60);
            const s = Math.floor(sec % 60);
            return `${m}:${String(s).padStart(2, "0")}`;
        }

        function formatClipDate(value) {
            if (!value) return "Non renseignée";
            const date = new Date(value);
            if (Number.isNaN(date.getTime())) return String(value);
            return new Intl.DateTimeFormat("fr-FR", { dateStyle: "long" }).format(date);
        }

        function redrawPlayerGlass(root) {
            const run = () => {
                for (const sel of [".mm-player-controls", ".mm-play-fab"]) {
                    const el = root?.querySelector(sel);
                    if (!el) continue;
                    const rect = el.getBoundingClientRect();
                    const r = parseFloat(getComputedStyle(el).borderTopLeftRadius) || 0;
                    el.dispatchEvent(new CustomEvent("lg:redessiner", {
                        bubbles: true,
                        detail: { w: Math.round(rect.width), h: Math.round(rect.height), r }
                    }));
                }
            };
            requestAnimationFrame(run);
            setTimeout(run, 120);
        }

        function mountLiquidPlayer(container, { src, poster, title }) {
            const speeds = [0.75, 1, 1.25, 1.5, 2];
            let speedIdx = 1;
            let hideTimer = null;
            let dragging = false;

            container.innerHTML = `
                <div class="mm-player is-controls-visible" tabindex="0" role="region" aria-label="Lecteur vidéo : ${esc(title)}">
                    <video src="${esc(src)}" preload="metadata" playsinline></video>
                    <img class="mm-player-poster" src="${esc(poster)}" alt="${esc(title)}">
                    <div class="mm-player-center">
                        <button type="button" class="mm-play-fab" aria-label="Lire">${MM_PLAY_PAUSE_MARKUP}</button>
                    </div>
                    <div class="mm-player-controls">
                        <div class="mm-timeline" aria-label="Position de lecture">
                            <div class="mm-timeline-track">
                                <div class="mm-timeline-buffer"></div>
                                <div class="mm-timeline-fill"></div>
                            </div>
                            <div class="mm-timeline-thumb"></div>
                        </div>
                        <div class="mm-controls-row">
                            <div class="mm-controls-group">
                                <button type="button" class="mm-btn" data-act="play" aria-label="Lire">${MM_PLAY_PAUSE_MARKUP}</button>
                                <button type="button" class="mm-btn" data-act="back" aria-label="Reculer de 10 secondes">${MM_ICONS.back10}</button>
                                <button type="button" class="mm-btn" data-act="fwd" aria-label="Avancer de 10 secondes">${MM_ICONS.fwd10}</button>
                                <div class="mm-volume-wrap">
                                    <button type="button" class="mm-btn" data-act="mute" aria-label="Couper le son">${MM_ICONS.volHigh}</button>
                                    <input type="range" class="mm-volume-slider" min="0" max="1" step="0.02" value="1" aria-label="Volume">
                                </div>
                                <span class="mm-time">0:00 / 0:00</span>
                            </div>
                            <div class="mm-controls-group">
                                <button type="button" class="mm-speed-btn" data-act="speed" aria-label="Vitesse de lecture">1x</button>
                                <button type="button" class="mm-btn" data-act="pip" aria-label="Picture-in-Picture">${MM_ICONS.pip}</button>
                                <button type="button" class="mm-btn" data-act="fs" aria-label="Plein écran">${MM_ICONS.expand}</button>
                            </div>
                        </div>
                    </div>
                </div>
            `;

            const root = container.querySelector(".mm-player");
            const video = root.querySelector("video");
            const fab = root.querySelector(".mm-play-fab");
            const timeline = root.querySelector(".mm-timeline");
            const fill = root.querySelector(".mm-timeline-fill");
            const buffer = root.querySelector(".mm-timeline-buffer");
            const thumb = root.querySelector(".mm-timeline-thumb");
            const timeEl = root.querySelector(".mm-time");
            const volSlider = root.querySelector(".mm-volume-slider");
            const playBtn = root.querySelector('[data-act="play"]');
            const muteBtn = root.querySelector('[data-act="mute"]');
            const speedBtn = root.querySelector('[data-act="speed"]');

            const syncPlayState = () => {
                const playing = !video.paused && !video.ended;
                root.classList.toggle("is-playing", playing);
                if (playing) root.classList.add("has-started");
                const label = playing ? "Pause" : "Lire";
                playBtn.setAttribute("aria-label", label);
                fab.setAttribute("aria-label", label);
            };

            const scheduleHide = () => {
                clearTimeout(hideTimer);
                root.classList.add("is-controls-visible");
                if (!video.paused) {
                    hideTimer = setTimeout(() => root.classList.remove("is-controls-visible"), 2200);
                }
            };

            const updateProgress = () => {
                const dur = video.duration || 0;
                const pct = dur ? (video.currentTime / dur) * 100 : 0;
                fill.style.width = `${pct}%`;
                thumb.style.left = `${pct}%`;
                timeEl.textContent = `${fmtTime(video.currentTime)} / ${fmtTime(dur)}`;

                if (video.buffered.length && dur) {
                    const bufEnd = video.buffered.end(video.buffered.length - 1);
                    buffer.style.width = `${Math.min(100, (bufEnd / dur) * 100)}%`;
                }
            };

            const seekFromClientX = (clientX) => {
                const rect = timeline.getBoundingClientRect();
                const ratio = Math.max(0, Math.min(1, (clientX - rect.left) / rect.width));
                if (video.duration) {
                    video.currentTime = ratio * video.duration;
                    updateProgress();
                }
            };

            const togglePlay = () => (video.paused ? video.play().catch(() => {}) : video.pause());

            video.addEventListener("click", togglePlay);
            fab.addEventListener("click", togglePlay);
            playBtn.addEventListener("click", togglePlay);

            root.querySelector('[data-act="back"]').addEventListener("click", () => {
                video.currentTime = Math.max(0, video.currentTime - 10);
                scheduleHide();
            });

            root.querySelector('[data-act="fwd"]').addEventListener("click", () => {
                video.currentTime = Math.min(video.duration || Infinity, video.currentTime + 10);
                scheduleHide();
            });

            const syncVolume = () => {
                const muted = video.muted || video.volume === 0;
                muteBtn.innerHTML = muted ? MM_ICONS.volMute : MM_ICONS.volHigh;
                volSlider.value = muted ? 0 : video.volume;
            };

            muteBtn.addEventListener("click", () => {
                video.muted = !video.muted;
                syncVolume();
            });

            volSlider.addEventListener("input", () => {
                video.volume = Number(volSlider.value);
                video.muted = video.volume === 0;
                syncVolume();
            });

            speedBtn.addEventListener("click", () => {
                speedIdx = (speedIdx + 1) % speeds.length;
                video.playbackRate = speeds[speedIdx];
                speedBtn.textContent = `${speeds[speedIdx]}x`;
            });

            root.querySelector('[data-act="pip"]').addEventListener("click", async () => {
                try {
                    if (document.pictureInPictureElement) await document.exitPictureInPicture();
                    else if (document.pictureInPictureEnabled) await video.requestPictureInPicture();
                } catch {}
            });

            root.querySelector('[data-act="fs"]').addEventListener("click", async () => {
                try {
                    if (document.fullscreenElement) await document.exitFullscreen();
                    else await root.requestFullscreen();
                } catch {}
            });

            timeline.addEventListener("pointerdown", (e) => {
                dragging = true;
                timeline.classList.add("is-dragging");
                timeline.setPointerCapture(e.pointerId);
                seekFromClientX(e.clientX);
            });

            timeline.addEventListener("pointermove", (e) => {
                if (dragging) seekFromClientX(e.clientX);
            });

            const endDrag = () => {
                if (!dragging) return;
                dragging = false;
                timeline.classList.remove("is-dragging");
                scheduleHide();
            };

            timeline.addEventListener("pointerup", endDrag);
            timeline.addEventListener("pointercancel", endDrag);

            root.addEventListener("pointermove", scheduleHide);
            root.addEventListener("mouseleave", () => {
                if (!video.paused && !dragging) root.classList.remove("is-controls-visible");
            });

            root.addEventListener("keydown", (e) => {
                if (e.code === "Space" || e.key === "k") { e.preventDefault(); togglePlay(); }
                else if (e.key === "m") { video.muted = !video.muted; syncVolume(); }
                else if (e.key === "f") { root.querySelector('[data-act="fs"]').click(); }
                else if (e.key === "ArrowLeft") { video.currentTime = Math.max(0, video.currentTime - 5); }
                else if (e.key === "ArrowRight") { video.currentTime = Math.min(video.duration || Infinity, video.currentTime + 5); }
            });

            video.addEventListener("play", () => { syncPlayState(); scheduleHide(); });
            video.addEventListener("pause", () => { syncPlayState(); clearTimeout(hideTimer); root.classList.add("is-controls-visible"); });
            video.addEventListener("ended", syncPlayState);
            video.addEventListener("timeupdate", updateProgress);
            video.addEventListener("progress", updateProgress);
            video.addEventListener("loadedmetadata", updateProgress);
            document.addEventListener("fullscreenchange", () => redrawPlayerGlass(root));

            redrawPlayerGlass(root);
        }

        const page = document.getElementById("page");
        const etat = (texte) => {
            page.innerHTML = `<div class="state-box">${esc(texte)}</div>`;
        };

        function habiller(titre, image, desc) {
            document.title = `${titre} | Morgann Music Clips`;
            const url = location.origin + location.pathname + location.search;
            document.getElementById("canonicalLink").href = url;
            for (const [id, v] of [
                ["metaDesc", desc],
                ["metaOgTitle", titre],
                ["metaOgDesc", desc],
                ["metaOgImage", image],
                ["metaTwitterTitle", titre],
                ["metaTwitterDesc", desc],
                ["metaTwitterImage", image]
            ]) {
                document.getElementById(id).content = v;
            }
            document.getElementById("flippedBackdropLayer").style.backgroundImage = `url("${image.replace(/"/g, "%22")}")`;
            document.getElementById("flippedBackdrop").hidden = false;
            window.MMNavbarColors?.setFromImage(image);
        }

        (async () => {
            try {
                const id = new URLSearchParams(location.search).get("clip");
                const [a, r, t] = segments();
                const tous = await chargerClips();
                const deLaPiste = tous.filter((c) => c.artistSlug === a && c.releaseSlug === r && c.trackSlug === t);
                const clip = tous.find((c) => String(c.id) === id) || deLaPiste[0];
                if (!clip) return etat("Clip introuvable.");

                const autres = tous.filter((c) => c.id !== clip.id && c.artistSlug === clip.artistSlug).slice(0, 6);
                const desc = `${clip.category || "Clip"} de « ${clip.titre} » par ${clip.artiste}.`;
                habiller(`${clip.titre} — ${clip.artiste}`, clip.cover, desc);

                document.getElementById("schemaOrgData").textContent = JSON.stringify({
                    "@context": "https://schema.org",
                    "@type": "VideoObject",
                    name: `${clip.titre} — ${clip.artiste}`,
                    description: desc,
                    contentUrl: clip.url_video,
                    thumbnailUrl: clip.cover,
                    ...(clip.date ? { uploadDate: clip.date } : {})
                });

                page.innerHTML = `
                    <main class="clip-main">
                        <div id="clipPlayerMount"></div>
                        <h1 class="track-title">${esc(clip.titre)}</h1>
                        <div class="track-sub-links">
                            <a href="/${esc(clip.artistSlug)}/">${esc(clip.artiste)}</a>
                            <a href="${esc(clip.sortieUrl)}">${esc(clip.sortie)}</a>
                            ${clip.category ? `<span>${esc(clip.category)}</span>` : ""}
                        </div>
                        <div class="hero-actions-row">
                            <a class="mm-link-btn" target="_blank" rel="noopener" href="https://link.morgannmusic.uk/sortie?id=${encodeURIComponent(clip.releaseId)}">Morgann Music Link</a>
                            <a class="mm-play-btn" target="_blank" rel="noopener" href="https://play.morgannmusic.uk/sortie?id=${encodeURIComponent(clip.releaseId)}">Écouter sur Morgann Music Play</a>
                        </div>
                        <section class="lyrics-card" aria-labelledby="clip-infos-title">
                            <div class="lyrics-card-header"><h2 id="clip-infos-title">Informations du clip</h2></div>
                            <dl class="clip-details-grid">
                                <div class="clip-detail"><dt>Titre</dt><dd>${esc(clip.titre)}</dd></div>
                                <div class="clip-detail"><dt>Artiste</dt><dd><a href="/${esc(clip.artistSlug)}/">${esc(clip.artiste)}</a></dd></div>
                                <div class="clip-detail"><dt>Sortie</dt><dd><a href="${esc(clip.sortieUrl)}">${esc(clip.sortie)}</a> (#${esc(clip.releaseId)})</dd></div>
                                <div class="clip-detail"><dt>Piste</dt><dd>${esc(clip.track_number)} — ${esc(clip.titre)}</dd></div>
                                <div class="clip-detail"><dt>Catégorie</dt><dd>${esc(clip.category || "Non renseignée")}</dd></div>
                                <div class="clip-detail"><dt>Statut</dt><dd>${esc(clip.statut || "en attente")}</dd></div>
                                <div class="clip-detail"><dt>Ajouté le</dt><dd>${esc(formatClipDate(clip.date))}</dd></div>
                                <div class="clip-detail"><dt>Identifiant</dt><dd>#${esc(clip.id)}</dd></div>
                                <div class="clip-detail clip-detail-wide"><dt>Crédits</dt><dd>${esc(clip.credits || "Non renseignés")}</dd></div>
                            </dl>
                        </section>
                        ${autres.length ? `<section class="section-block"><div class="section-header"><h2>Autres clips de ${esc(clip.artiste)}</h2></div><div class="grid-tracks">${autres.map(carteClip).join("")}</div></section>` : ""}
                    </main>`;

                mountLiquidPlayer(document.getElementById("clipPlayerMount"), {
                    src: clip.url_video,
                    poster: clip.cover,
                    title: `${clip.titre} — ${clip.artiste}`
                });

                const { initLiquidGlassForChromium } = await import("https://mm-cp.uk/portail/js/liquid-glass.js");
                initLiquidGlassForChromium?.();
                redrawPlayerGlass(document.getElementById("clipPlayerMount"));
            } catch (err) {
                console.error(err);
                etat("Impossible de charger le clip. Rechargez la page.");
            }
        })();
    </script>

</body>

</html>
