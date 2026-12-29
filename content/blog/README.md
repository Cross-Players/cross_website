# Blog posts for www.crosstechedu.site

Each post is one JSON file:

```
content/blog/<lang>/<slug>.json      lang = en | vi | ja | ko
web/images/blog/<file>               optional cover image (1200×675, JPG/WebP)
```

English posts are served at `/blog/<slug>`, other languages at
`/<lang>/blog/<slug>`. The build (`jaspr build`) reads every file here, skips
drafts and fails with the file name if a post is malformed. Posts appear on
`/blog` newest first and in `sitemap.xml`, with `BlogPosting` JSON-LD,
Open Graph `article` tags and hreflang links between translations.

The shape matches the articles on www.crosstechedu.com
(cross-web-com `content/<lang>/articles/*.json`), plus `draft`:

| Field             | Required | Notes |
|-------------------|----------|-------|
| `slug`            | yes      | Same as the file name. Lowercase letters, digits, hyphens. |
| `title`           | yes      | Under 60 characters works best in search results. |
| `description`     | yes      | 70–160 characters. Used as the meta description and the card text. |
| `published`       | yes      | `YYYY-MM-DD`. Sorts the list. |
| `updated`         | no       | `YYYY-MM-DD`. Defaults to `published`. |
| `body`            | yes      | Markdown (GitHub flavour: tables, fenced code). Start sections at `##`; the page already has the `h1`. |
| `translation_key` | no       | Same value on every translation of one article, so they link with hreflang. Defaults to the slug. |
| `author`          | no       | Defaults to `Cross Tech Edu`. |
| `cover`           | no       | Site path, e.g. `/images/blog/kigo-phonics.jpg`. |
| `cover_alt`       | no       | Describe the image. |
| `draft`           | no       | `true` keeps the post out of the build. |

Do not publish the same article on both sites: www.crosstechedu.com is for
Vietnamese readers, this site is for Japanese and Korean readers first.

Add every new article's `translation_key` to a topic in `topics.json`. Its
"Read next" links come from that topic, so an article left out only gets
links from other topics. Give each article a `cover` (1200×630 works for both
the page and social previews) so its shared link shows its own picture.

`kigo-english-sample.json` is a format example and stays a draft.
