# wset

WSET Spirits landing page for **Sonal Holland Academy**: mobile-first, animated, and built for ad conversions.

**Lighthouse: 100 / 100 / 100 / 100** (Performance, Accessibility, Best Practices, SEO) on mobile and desktop. The full reports are in [`lighthouse-reports/`](lighthouse-reports/).

## Structure

| Path | What it is |
|---|---|
| `site/` | Deployable static site. Upload the contents of this folder (minified `index.html`, AVIF/WebP images, self-hosted fonts, hero video). |
| `source/index.html` | Readable source of the page. Edit this, then minify into `site/index.html`. |
| `lighthouse-reports/` | Lighthouse HTML reports (production-like server and plain local server). |
| `start-local-server.command` | macOS double-click launcher that serves `site/` at http://localhost:5500. |

## Live site (Vercel)

Deployed on Vercel. `vercel.json` sets `outputDirectory` to `site/`, so no build step is needed, plus long-cache headers for `img/`, `fonts/` and `video/`. Every push to `main` redeploys automatically.

## Live site (GitHub Pages)

`site/` deploys automatically to **https://genziitian.github.io/wset/** on every push to `main`, through `.github/workflows/pages.yml`.
One-time setup: in the repository, go to **Settings → Pages → Build and deployment → Source** and choose **GitHub Actions**.

## Run locally

```bash
cd site && python3 -m http.server 5500
# open http://localhost:5500
```

## Before going live

1. **Enquiry form:** set the `<form id="enquiryForm" action="">` endpoint (for example a Google Sheets / Apps Script web app). Until then, submissions are not saved.
2. **Mobile sticky bar:** has "Explore Courses" (`#courses`) and "Speak to an Advisor" (`#enquire`). Point the second to `tel:` or WhatsApp if preferred.
3. **Ad tracking:** add the Meta Pixel / Google Ads tag after the `load` event to keep Performance at 100, and fire a Lead event on form submit.
4. **URLs:** update `canonical` and `og:url` / `og:image` if the page isn't at `https://academy.sonalholland.com/wset-spirits/`.

## Hosting

- Serve over HTTPS with Brotli/gzip for `.html`.
- Cache headers: `index.html` as `no-cache`; `img/`, `fonts/` and `video/` as `max-age=31536000, immutable`.
- Host it as a standalone static page. Inside a WordPress theme, theme and plugin assets will lower the score.
- All CSS classes are prefixed `sha-` so outside styles can't collide with them. Keep the prefix on any new elements.

## Credits

Fonts: Plus Jakarta Sans and Fraunces, SIL Open Font License (see `site/fonts/`).
