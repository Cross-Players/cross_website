# Cross Tech Edu website (www.crosstechedu.site)

Static site built with [Jaspr](https://jaspr.site) (static mode), deployed on
Vercel from the committed `build/jaspr` folder.

## Content and languages

- All page copy lives in `lib/content/site_content.dart`, in English,
  Vietnamese, Japanese and Korean. Each string is an `L` record with one field
  per language, so a missing translation fails the build.
- Titles and descriptions for search engines are in `lib/components/seo.dart`.
- Each language has its own URLs: `/`, `/about`, `/blog`, `/privacy` in
  English and the same under `/vi`, `/ja` and `/ko`, linked with `hreflang`.
- Blog posts are JSON files in `content/blog/<lang>/<slug>.json` (Markdown
  body), served at `/blog/<slug>` (English) or `/<lang>/blog/<slug>`. See
  `content/blog/README.md` for the format. Adding a post needs a new build
  (step 2 below) before it goes live.
- Styles: `web/styles/site.css` (`.x-*` classes).

## Build and deploy

1. Put the Firebase admin key in `lib/.env/` (careers listings are read at
   build time; without it the careers page shows "no open positions").
2. `jaspr build --sitemap-domain=https://www.crosstechedu.site --sitemap-exclude='^/(adminQuyenAnh|careers)'`
3. Commit `lib`, `web`, `content` and `build/jaspr`, then push to `main`.
