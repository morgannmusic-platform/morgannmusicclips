<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sortie — Morgann Music Clips</title>
    <meta name="description" id="metaDesc"
        content="Regardez les clips officiels des artistes distribués par Morgann Music CP.">
    <link rel="canonical" id="canonicalLink" href="https://clips.morgannmusic.uk/">
    <link rel="icon" href="/favicon.ico" sizes="any">
    <link rel="icon" type="image/svg+xml" href="/assets/img/logo.svg">
    <link rel="apple-touch-icon" href="/assets/img/apple-touch-icon.png">

    <meta property="og:title" id="metaOgTitle" content="Sortie — Morgann Music Clips">
    <meta property="og:description" id="metaOgDesc"
        content="Regardez les clips officiels des artistes distribués par Morgann Music CP.">
    <meta property="og:image" id="metaOgImage" content="https://clips.morgannmusic.uk/assets/img/logo-txt.png">
    <meta property="og:type" content="video.other">
    <meta property="og:site_name" content="Morgann Music Clips">

    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" id="metaTwitterTitle" content="Sortie — Morgann Music Clips">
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

        .release-hero-section {
            width: 100%;
            max-width: 780px;
            padding: 48px 20px 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }

        .cover-wrapper {
            width: 300px;
            height: 300px;
            position: relative;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: var(--shadow-hover);
            border: 1px solid var(--border-color);
            background: var(--bg-card);
            margin-bottom: 22px;
        }

        .cover-img,
        .cover-video {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .cover-video {
            position: absolute;
            inset: 0;
            opacity: 0;
            visibility: hidden;
            z-index: 2;
            transition: opacity 0.3s ease;
        }

        /* La pochette statique reste presente dans le DOM pour les robots d'indexation ;
           la video animee la recouvre (position absolute, z-index: 2). */
        .cover-wrapper.is-video-ready .cover-video {
            opacity: 1;
            visibility: visible;
        }

        .release-title {
            font-size: clamp(1.75rem, 4vw, 2.5rem);
            font-weight: 800;
            color: var(--text-primary);
            line-height: 1.15;
            letter-spacing: -0.03em;
            margin-bottom: 6px;
        }

        .release-artist-meta {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: baseline;
            gap: 6px 10px;
            margin-bottom: 20px;
        }

        .release-artist-link {
            font-size: 1.05rem;
            font-weight: 700;
            color: var(--text-secondary);
            text-decoration: none;
            transition: color 0.2s ease, opacity 0.2s ease;
        }

        .release-artist-link:hover {
            color: var(--text-primary);
            text-decoration: underline;
        }

        .release-feats-text {
            font-size: 0.98rem;
            font-weight: 600;
            color: var(--text-secondary);
        }

        .release-feat-link {
            color: var(--text-primary);
            font-weight: 700;
            text-decoration: none;
        }

        .release-feat-link:hover {
            text-decoration: underline;
        }

        .mm-link-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 13px 24px;
            border-radius: 999px;
            text-decoration: none;
            font-weight: 700;
            font-size: 0.92rem;
            color: #111215;
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            box-shadow: 0 8px 22px rgba(252, 143, 176, 0.28);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .mm-link-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(252, 143, 176, 0.4);
        }

        .mm-link-btn svg {
            width: 18px;
            height: 18px;
            flex-shrink: 0;
        }

        .release-content {
            width: 100%;
            max-width: 780px;
            padding: 12px 20px 80px;
            display: flex;
            flex-direction: column;
            gap: 24px;
        }

        .tracks-card {
            background: var(--bg-card);
            backdrop-filter: blur(22px) saturate(160%);
            -webkit-backdrop-filter: blur(22px) saturate(160%);
            border: 1px solid var(--border-color);
            border-radius: 26px;
            padding: 22px;
            box-shadow: var(--shadow-soft);
        }

        .tracks-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
            padding: 0 4px;
        }

        .tracks-header h2 {
            font-size: 1.15rem;
            font-weight: 800;
            color: var(--text-primary);
            letter-spacing: -0.02em;
        }

        .tracks-badge {
            font-size: 0.78rem;
            font-weight: 600;
            padding: 4px 11px;
            border-radius: 999px;
            background: var(--pill-bg);
            color: var(--text-secondary);
        }

        .tracks-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .track-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding: 13px 16px;
            border-radius: 18px;
            background: var(--pill-bg);
            border: 1px solid var(--border-color);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .track-item:not(.is-disabled):hover {
            transform: translateX(3px);
            background: var(--bg-card-hover);
        }

        .track-item.is-disabled {
            opacity: 0.48;
            filter: grayscale(0.85);
        }

        .track-left {
            display: flex;
            align-items: center;
            gap: 12px;
            flex: 1;
            min-width: 0;
        }

        .track-num {
            font-size: 0.85rem;
            font-weight: 800;
            color: var(--text-secondary);
            width: 24px;
            flex-shrink: 0;
        }

        .track-info {
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .track-name {
            font-size: 0.96rem;
            font-weight: 700;
            color: var(--text-primary);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .track-feats-line {
            font-size: 0.8rem;
            font-weight: 600;
            color: var(--text-secondary);
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            margin-top: 2px;
        }

        .track-no-lyrics-hint {
            font-size: 0.74rem;
            font-weight: 500;
            color: var(--text-secondary);
            margin-top: 2px;
        }

        .track-actions {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-shrink: 0;
        }

        .btn-track-lyrics {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 15px;
            border-radius: 999px;
            font-size: 0.82rem;
            font-weight: 700;
            text-decoration: none;
            color: #111215;
            background: linear-gradient(135deg, var(--accent-lime), var(--accent-pink));
            box-shadow: 0 4px 14px rgba(252, 143, 176, 0.25);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .btn-track-lyrics:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 18px rgba(252, 143, 176, 0.38);
        }

        .btn-track-play {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 14px;
            border-radius: 999px;
            font-size: 0.82rem;
            font-weight: 600;
            text-decoration: none;
            color: var(--text-primary);
            background: var(--bg-card);
            border: 1px solid var(--border-color);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .btn-track-play:hover {
            transform: translateY(-1px);
            background: var(--bg-card-hover);
        }

        .back-links-row {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 12px;
            margin-top: 8px;
        }

        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 22px;
            border-radius: 999px;
            background: var(--bg-card);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid var(--border-color);
            color: var(--text-primary);
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            box-shadow: var(--shadow-soft);
            transition: transform 0.2s ease, background 0.2s ease;
        }

        .back-btn:hover {
            transform: translateY(-2px);
            background: var(--bg-card-hover);
        }

        .state-box {
            padding: 90px 20px;
            text-align: center;
            color: var(--text-secondary);
            font-weight: 600;
            font-size: 1rem;
        }

        @media (max-width: 680px) {
            .cover-wrapper {
                width: 240px;
                height: 240px;
            }

            .track-item {
                flex-direction: column;
                align-items: stretch;
                gap: 12px;
            }

            .track-actions {
                width: 100%;
                justify-content: flex-end;
            }

            .btn-track-lyrics,
            .btn-track-play {
                flex: 1;
                justify-content: center;
                text-align: center;
            }
        }
    
    </style>
</head>

<body>
    <div class="flipped-backdrop" id="flippedBackdrop" hidden><div class="flipped-backdrop-layer" id="flippedBackdropLayer"></div></div>
    <div id="navbar-root"></div>
    <div class="release-page-wrapper" id="page"><div class="state-box">Chargement...</div></div>
    <footer class="footer"><p>&copy; 2026 Morgann Music Platforms — Morgann Music Clips</p></footer>
    <script src="/assets/navbar/navbar.js"></script>
    <script src="/assets/js/script.js"></script>
    <script>
        const page = document.getElementById("page");
        const etat = texte => page.innerHTML = `<div class="state-box">${texte}</div>`;
        function habiller(titre, image, desc) {
            document.title = `${titre} | Morgann Music Clips`;
            const url = location.origin + location.pathname + location.search;
            document.getElementById("canonicalLink").href = url;
            for (const [id, v] of [["metaDesc", desc], ["metaOgTitle", titre], ["metaOgDesc", desc], ["metaOgImage", image], ["metaTwitterTitle", titre], ["metaTwitterDesc", desc], ["metaTwitterImage", image]])
                document.getElementById(id).content = v;
            document.getElementById("flippedBackdropLayer").style.backgroundImage = `url("${image.replace(/"/g, "%22")}")`;
            document.getElementById("flippedBackdrop").hidden = false;
            window.MMColorAmbience?.fromImage(image);
        }

        (async () => {
            try {
                const params = new URLSearchParams(location.search);
                const [a, r] = segments();
                const id = params.get("id");
                const liste = (await chargerClips())
                    .filter(c => id ? String(c.releaseId) === id : c.artistSlug === a && c.releaseSlug === r)
                    .sort((x, y) => x.track_number - y.track_number);
                if (!liste.length) return etat("Aucun clip en ligne pour cette sortie.");
                const s = liste[0];
                const pochette = s.releaseCover || s.cover;
                habiller(`${s.sortie} — ${s.artiste}`, pochette, `Les clips de « ${s.sortie} » par ${s.artiste}.`);
                page.innerHTML = `
                    <section class="release-hero-section">
                        <div class="cover-wrapper"><img src="${esc(pochette)}" alt="Pochette de ${esc(s.sortie)}" class="cover-img"></div>
                        <h1 class="release-title">${esc(s.sortie)}</h1>
                        <div class="release-artist-meta"><a href="/${s.artistSlug}/" class="release-artist-link">${esc(s.artiste)}</a></div>
                        <a href="https://link.morgannmusic.uk/sortie?id=${s.releaseId}" target="_blank" rel="noopener" class="mm-link-btn">Morgann Music Link</a>
                    </section>
                    <main class="release-content">
                        <div class="grid-tracks">${liste.map(carteClip).join("")}</div>
                        <div class="back-links-row"><a href="/" class="back-btn">Accueil Clips</a></div>
                    </main>`;
            } catch (err) {
                console.error(err);
                etat("Impossible de charger les clips. Rechargez la page.");
            }
        })();
    </script>
</body>

</html>
