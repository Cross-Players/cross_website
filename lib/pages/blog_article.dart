import 'dart:convert';

import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/site_cookie_banner.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/models/blog_post.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:markdown/markdown.dart' as md;

/// One blog article, pre-rendered from its Markdown body at build time.
/// Styles live in web/styles/site.css (`.x-article*`).
class BlogArticle extends StatelessComponent {
  const BlogArticle({
    required this.post,
    required this.translations,
    this.related = const [],
    super.key,
  });

  final BlogPost post;

  /// Every published version of this article (same translation key),
  /// including [post] itself.
  final List<BlogPost> translations;

  /// Other articles in the same language to read next (see relatedPosts).
  final List<BlogPost> related;

  /// The SEO entry for [post].
  static SeoPage seoFor(BlogPost post) => (
        path: post.path,
        lang: post.lang,
        title: '${post.title} | $siteName',
        description: post.description,
        noIndex: false,
      );

  @override
  Component build(BuildContext context) {
    final lang = post.lang;
    String t(L text) => tx(text, lang);
    final url = '$siteUrl${post.path}';
    final indexPath = localPath(BlogPost.indexPath, lang);
    final image = post.cover.isEmpty ? null : '$siteUrl${post.cover}';
    final english = translations.where((other) => other.lang == 'en').firstOrNull;

    final ld = jsonEncode({
      '@context': 'https://schema.org',
      '@graph': [
        {
          '@type': 'BlogPosting',
          '@id': '$url#article',
          'mainEntityOfPage': url,
          'url': url,
          'headline': post.title,
          'description': post.description,
          'datePublished': post.published,
          'dateModified': post.updated,
          'inLanguage': lang,
          if (image != null) 'image': image,
          'author': post.author == siteName
              ? {'@id': organizationId}
              : {'@type': 'Person', 'name': post.author},
          'publisher': {'@id': organizationId},
          'isPartOf': {'@id': '$siteUrl$indexPath#blog'},
        },
        {
          '@type': 'BreadcrumbList',
          'itemListElement': [
            {
              '@type': 'ListItem',
              'position': 1,
              'name': t(NavText.homeCrumb),
              'item': '$siteUrl${localPath('/', lang)}',
            },
            {
              '@type': 'ListItem',
              'position': 2,
              'name': t(BlogText.kicker),
              'item': '$siteUrl$indexPath',
            },
            {
              '@type': 'ListItem',
              'position': 3,
              'name': post.title,
              'item': url,
            },
          ],
        },
      ],
    });

    return div(classes: 'x-page x-article-page', [
      PageSeo(
        seoFor(post),
        alternates: {
          for (final p in translations) p.lang: p.path,
          'x-default': (english ?? post).path,
        },
        ogType: 'article',
        image: image,
        jsonLd: ld,
      ),
      // The language switch leads to the blog index in each language, since
      // an article may not exist in every language.
      SiteHeader(lang: lang, path: BlogPost.indexPath),
      main_(id: 'main', [
        // ignore: prefer_html_methods
        Component.element(tag: 'article', classes: 'x-article', children: [
          header(classes: 'x-about-hero', [
            div(classes: 'x-wrap x-article-head', [
              a(classes: 'x-kicker', href: indexPath, [Component.text(t(BlogText.kicker))]),
              h1([Component.text(post.title)]),
              p(classes: 'x-lead', [Component.text(post.description)]),
              p(classes: 'x-article-meta', [
                // ignore: prefer_html_methods
                Component.element(
                  tag: 'time',
                  attributes: {'datetime': post.published},
                  children: [Component.text(formatDate(post.published, lang))],
                ),
                Component.text(' · ${t(BlogText.by)} ${post.author}'),
              ]),
            ]),
          ]),
          if (post.cover.isNotEmpty)
            div(classes: 'x-wrap x-article-cover', [
              img(src: post.cover, alt: post.coverAlt, width: 1200, height: 675),
            ]),
          div(classes: 'x-sec', [
            div(classes: 'x-wrap', [
              div(classes: 'x-article-body', [
                RawText(md.markdownToHtml(
                  post.body,
                  extensionSet: md.ExtensionSet.gitHubWeb,
                )),
              ]),
              if (related.isNotEmpty)
                nav(
                  classes: 'x-article-related',
                  attributes: {'aria-labelledby': 'related-title'},
                  [
                    h2(id: 'related-title', [Component.text(t(BlogText.related))]),
                    ul([
                      for (final r in related)
                        li([
                          a(href: r.path, [Component.text(r.title)]),
                          p([Component.text(r.description)]),
                        ]),
                    ]),
                  ],
                ),
              p(classes: 'x-article-back', [
                a(href: indexPath, [Component.text('← ${t(BlogText.back)}')]),
              ]),
            ]),
          ]),
        ]),
        section(classes: 'x-sec x-article-cta', attributes: {'aria-labelledby': 'cta-title'}, [
          div(classes: 'x-wrap', [
            h2(id: 'cta-title', [Component.text(t(BlogText.ctaTitle))]),
            p([Component.text(t(ContactText.body))]),
            a(
              classes: 'x-btn x-btn-primary',
              href: localPath('/#contact', lang),
              [Component.text(t(NavText.contact))],
            ),
          ]),
        ]),
      ]),
      SiteFooter(lang: lang),
      SiteCookieBanner(lang: lang),
    ]);
  }
}
