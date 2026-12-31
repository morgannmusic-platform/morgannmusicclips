(() => {
    const ROOT_ID = "navbar-root";

    const LINKS = [
        { label: "Clips", href: "/" },
        { label: "Lyrics", href: "https://lyrics.morgannmusic.uk/" },
        { label: "Play", href: "https://play.morgannmusic.uk/" },
        { label: "MMCP", href: "https://mm-cp.uk/" },
        { label: "Link", href: "https://link.morgannmusic.uk/" }
    ];

    function normalizePath(pathname) {
        return pathname.replace(/\/+$/, "") || "/";
    }

    function dispatchRedraw(el) {
        if (!el) return;
        const rect = el.getBoundingClientRect();
        const radius = parseFloat(getComputedStyle(el).borderTopLeftRadius) || 0;
        el.dispatchEvent(new CustomEvent("lg:redessiner", {
            bubbles: true,
            detail: {
                w: Math.round(rect.width),
                h: Math.round(rect.height),
                r: radius
            }
        }));
    }

    function renderNavbar() {
        const root = document.getElementById(ROOT_ID);
        if (!root) return;

        const currentPath = normalizePath(location.pathname);

        const navLinksHtml = LINKS.map((item) => {
            const isLocal = item.href.startsWith("/");
            const isCurrent = isLocal && normalizePath(item.href) === currentPath;
            const targetAttrs = isLocal ? "" : ` target="_blank" rel="noopener"`;
            return `<a class="mm-nav-link" href="${item.href}"${targetAttrs}${isCurrent ? ' aria-current="page"' : ""}>${item.label}</a>`;
        }).join("");

        const drawerLinksHtml = LINKS.map((item) => {
            const isLocal = item.href.startsWith("/");
            const isCurrent = isLocal && normalizePath(item.href) === currentPath;
            const targetAttrs = isLocal ? "" : ` target="_blank" rel="noopener"`;
            return `<a href="${item.href}"${targetAttrs}${isCurrent ? ' aria-current="page"' : ""}>${item.label}</a>`;
        }).join("");

        root.innerHTML = `
            <header class="mm-navbar-wrap">
                <nav class="mm-navbar" aria-label="Navigation principale">
                    <a class="mm-brand" href="/">
                        <span class="mm-brand-mark">
                            <img src="https://mm-cp.uk/assets/img/icons/clair.png" alt="Morgann Music Clips">
                        </span>
                        <span>Clips</span>
                    </a>
                    <div class="mm-nav-links">${navLinksHtml}</div>
                    <div class="mm-nav-actions">
                        <button type="button" class="mm-burger" aria-label="Ouvrir le menu" aria-expanded="false" aria-controls="mmNavDrawer">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.1" stroke-linecap="round" aria-hidden="true">
                                <path d="M4 7h16M4 12h16M4 17h16"/>
                            </svg>
                        </button>
                    </div>
                </nav>
                <div class="mm-drawer" id="mmNavDrawer" role="navigation" aria-label="Menu mobile">
                    ${drawerLinksHtml}
                </div>
            </header>
        `;

        const nav = root.querySelector(".mm-navbar");
        const burger = root.querySelector(".mm-burger");
        const drawer = root.querySelector(".mm-drawer");

        burger?.addEventListener("click", () => {
            const open = drawer.classList.toggle("is-open");
            burger.setAttribute("aria-expanded", String(open));
            requestAnimationFrame(() => {
                dispatchRedraw(nav);
                if (open) dispatchRedraw(drawer);
            });
        });

        window.addEventListener("resize", () => {
            dispatchRedraw(nav);
            if (drawer?.classList.contains("is-open")) dispatchRedraw(drawer);
        }, { passive: true });

        requestAnimationFrame(() => dispatchRedraw(nav));
    }

    function rgbToHex(r, g, b) {
        return "#" + [r, g, b]
            .map((v) => Math.max(0, Math.min(255, Math.round(v))).toString(16).padStart(2, "0"))
            .join("");
    }

    function extractAccentColors(img) {
        const canvas = document.createElement("canvas");
        const ctx = canvas.getContext("2d", { willReadFrequently: true });
        if (!ctx) return null;

        canvas.width = 24;
        canvas.height = 24;
        ctx.drawImage(img, 0, 0, 24, 24);
        const { data } = ctx.getImageData(0, 0, 24, 24);

        let left = [217, 255, 143];
        let right = [252, 143, 176];
        let bestLeftScore = -1;
        let bestRightScore = -1;

        for (let y = 0; y < 24; y++) {
            for (let x = 0; x < 24; x++) {
                const i = (y * 24 + x) * 4;
                const r = data[i];
                const g = data[i + 1];
                const b = data[i + 2];
                const a = data[i + 3];
                if (a < 128) continue;

                const max = Math.max(r, g, b);
                const min = Math.min(r, g, b);
                const sat = max === 0 ? 0 : (max - min) / max;
                const lum = (r + g + b) / 3;
                const score = sat * 1.4 + (lum > 45 && lum < 235 ? 0.4 : 0);

                if (x < 12 && score > bestLeftScore) {
                    bestLeftScore = score;
                    left = [r, g, b];
                } else if (x >= 12 && score > bestRightScore) {
                    bestRightScore = score;
                    right = [r, g, b];
                }
            }
        }

        return [rgbToHex(...left), rgbToHex(...right)];
    }

    window.MMNavbarColors = {
        setFromImage(imageUrl) {
            const nav = document.querySelector(".mm-navbar");
            if (!nav || !imageUrl) return;

            const img = new Image();
            img.crossOrigin = "anonymous";
            img.onload = () => {
                try {
                    const colors = extractAccentColors(img);
                    if (!colors) return;
                    nav.style.setProperty("--mm-nav-accent-1", colors[0]);
                    nav.style.setProperty("--mm-nav-accent-2", colors[1]);
                } catch { }
            };
            img.src = imageUrl;
        }
    };

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", renderNavbar, { once: true });
    } else {
        renderNavbar();
    }
})();