import 'dart:convert';

import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/site_cookie_banner.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/models/blog_post.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// The blog index at /blog (and /vi/blog, /ja/blog, /ko/blog). Lists the
/// posts written in [lang]; a language with no posts yet lists the English
/// ones, with a note. Styles live in web/styles/site.css (`.x-post*`).
class BlogIndex extends StatelessComponent {
  const BlogIndex({required this.lang, required this.posts, super.key});

  /// Site language code, from the route.
  final String lang;

  /// Every published post, all languages, newest first.
  final List<BlogPost> posts;

  @override
  Component build(BuildContext context) {
    String t(L text) => tx(text, lang);
    final own = posts.where((post) => post.lang == lang).toList();
    final fallback = own.isEmpty && lang != 'en';
    final shown =
        fallback ? posts.where((post) => post.lang == 'en').toList() : own;
    final page = seoPage(BlogPost.indexPath, lang);
    final url = '$siteUrl${page.path}';

    final ld = jsonEncode({
      '@context': 'https://schema.org',
      '@graph': [
        {
          '@type': 'Blog',
          '@id': '$url#blog',
          'url': url,
          'name': page.title,
          'description': page.description,
          'inLanguage': lang,
          'publisher': {'@id': organizationId},
          'blogPost': [
            for (final p in shown)
              {
                '@type': 'BlogPosting',
                'headline': p.title,
                'url': '$siteUrl${p.path}',
                'datePublished': p.published,
                'dateModified': p.updated,
                'inLanguage': p.lang,
              },
          ],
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
              'item': url,
            },
          ],
        },
      ],
    });

    return div(classes: 'x-page x-blog-page', [
      PageSeo(page, enPath: BlogPost.indexPath, jsonLd: ld),
      SiteHeader(lang: lang, path: BlogPost.indexPath),
      main_(id: 'main', [
        section(classes: 'x-about-hero', attributes: {'aria-labelledby': 'blog-title'}, [
          div(classes: 'x-wrap', [
            p(classes: 'x-kicker', [Component.text(t(BlogText.kicker))]),
            h1(id: 'blog-title', [Component.text(t(BlogText.title))]),
            p(classes: 'x-lead', [Component.text(t(BlogText.lead))]),
          ]),
        ]),
        section(classes: 'x-sec', attributes: {'aria-labelledby': 'posts-title'}, [
          div(classes: 'x-wrap', [
            div(classes: 'x-head', [
              h2(id: 'posts-title', [Component.text(t(BlogText.listTitle))]),
              if (fallback && shown.isNotEmpty)
                p([Component.text(t(BlogText.inEnglish))]),
            ]),
            if (shown.isEmpty)
              p(classes: 'x-lead', [Component.text(t(BlogText.empty))])
            else
              ul(classes: 'x-posts', [
                for (final post in shown) li([_card(post, t)]),
              ]),
          ]),
        ]),
      ]),
      SiteFooter(lang: lang),
      SiteCookieBanner(lang: lang),
    ]);
  }

  Component _card(BlogPost post, String Function(L) t) {
    return a(
      classes: 'x-post',
      href: post.path,
      attributes: post.lang == lang ? null : {'hreflang': post.lang},
      [
        if (post.cover.isNotEmpty)
          img(
            src: post.cover,
            alt: '',
            width: 1200,
            height: 675,
            loading: MediaLoading.lazy,
          ),
        div(classes: 'x-post-body', [
          // ignore: prefer_html_methods
          Component.element(
            tag: 'time',
            attributes: {'datetime': post.published},
            children: [Component.text(formatDate(post.published, lang))],
          ),
          h3([Component.text(post.title)]),
          p([Component.text(post.description)]),
          span(classes: 'x-post-more', [Component.text(t(BlogText.readMore))]),
        ]),
      ],
    );
  }
}
