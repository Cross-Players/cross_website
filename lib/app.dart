import 'package:cross_website/components/seo.dart';
import 'package:cross_website/constants/app_colors.dart';
import 'package:cross_website/models/blog_post.dart';
import 'package:cross_website/pages/about_new.dart';
import 'package:cross_website/pages/admin.dart';
import 'package:cross_website/pages/blog_article.dart';
import 'package:cross_website/pages/blog_index.dart';
import 'package:cross_website/pages/careers.dart';
import 'package:cross_website/pages/policy/gplx_policy.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/data/related_posts.dart';
import 'package:cross_website/pages/privacy.dart';
import 'package:cross_website/pages/products.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'pages/home.dart';

/// The site shell. Rendered on the server only: every route is pre-rendered
/// to static HTML, and just the interactive pieces hydrate in the browser
/// (`@client` components: SiteHeader, SiteCookieBanner and GPLXPolicy). This
/// keeps the client JavaScript to what those pieces need.
class App extends StatelessComponent {
  const App({
    this.careerJobs = const [],
    this.careersErrorMessage,
    this.blogPosts = const [],
    this.blogTopics = const {},
  });

  /// Job listings fetched once, server-side, in `main.server.dart` (static
  /// mode: baked in at build time).
  final List<Map<String, String>> careerJobs;
  final String? careersErrorMessage;

  /// Published blog posts in every language, newest first, read from
  /// content/blog/ in `main.server.dart` at build time.
  final List<BlogPost> blogPosts;

  /// Topic name -> translation keys, from content/blog/topics.json; used to
  /// link related articles.
  final Map<String, List<String>> blogTopics;

  /// Newest `updated` date among the posts in [lang], for the blog index's
  /// sitemap entry.
  DateTime? _blogLastMod(String lang) {
    final dates = [
      for (final p in blogPosts)
        if (p.lang == lang) p.updated,
    ]..sort();
    return dates.isEmpty ? null : DateTime.parse(dates.last);
  }

  @override
  Component build(BuildContext context) {
    Component pageFor(String enPath, String lang) => switch (enPath) {
          '/' => Home(lang: lang),
          '/about' => AboutNew(lang: lang),
          '/products' => Products(lang: lang),
          '/blog' => BlogIndex(lang: lang, posts: blogPosts),
          _ => Privacy(lang: lang),
        };

    return div(classes: 'main', [
      Router(
        routes: [
          // Every translated page in every language: /, /vi, /ja, /ko, ...
          for (final enPath in translatedPaths)
            for (final lang in siteLangs)
              Route(
                path: seoPage(enPath, lang).path,
                title: seoPage(enPath, lang).title,
                settings: RouteSettings(
                  lastMod: enPath == '/blog' ? _blogLastMod(lang) : null,
                  changeFreq: switch (enPath) {
                    '/privacy' => ChangeFreq.yearly,
                    '/blog' => ChangeFreq.daily,
                    _ => ChangeFreq.monthly,
                  },
                  priority: switch (enPath) {
                    '/' => 1.0,
                    '/about' || '/products' => 0.8,
                    '/blog' => 0.7,
                    _ => 0.3,
                  },
                ),
                builder: (context, state) => pageFor(enPath, lang),
              ),
          // One pre-rendered page per published article.
          for (final post in blogPosts)
            Route(
              path: post.path,
              title: BlogArticle.seoFor(post).title,
              settings: RouteSettings(
                  lastMod: DateTime.parse(post.updated),
                  changeFreq: ChangeFreq.monthly,
                  priority: 0.6),
              builder: (context, state) => BlogArticle(
                post: post,
                translations: [
                  for (final p in blogPosts)
                    if (p.translationKey == post.translationKey) p,
                ],
                related: relatedPosts(post, blogPosts, blogTopics),
              ),
            ),
          Route(
            path: '/careers',
            title: SeoPages.careers.title,
            builder: (context, state) => Careers(
              jobs: careerJobs,
              errorMessage: careersErrorMessage,
            ),
          ),
          Route(
            path: '/adminQuyenAnh',
            title: SeoPages.admin.title,
            builder: (context, state) => const Admin(),
          ),
          Route(
            path: SeoPages.gplxPolicy.path,
            title: SeoPages.gplxPolicy.title,
            settings: const RouteSettings(
                changeFreq: ChangeFreq.yearly, priority: 0.3),
            builder: (context, state) => const GPLXPolicy(),
          ),
        ],
      ),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
        css('.main', [
          css('&').styles(
            display: Display.flex,
            maxWidth: 100.percent,
            flexDirection: FlexDirection.column,
            backgroundColor: AppColors.backgroundTheme,
          ),
          css('section').styles(
            display: Display.flex,
            flexDirection: FlexDirection.column,
            justifyContent: JustifyContent.center,
            alignItems: AlignItems.center,
            flex: Flex(grow: 1),
          ),
          css('h1, h4, p').styles(
            color: AppColors.textBlack,
          ),
        ]),
        css('.loading-container', [
          css('&').styles(
            display: Display.flex,
            width: 100.vw,
            height: 100.vh,
            justifyContent: JustifyContent.center,
            alignItems: AlignItems.center,
            backgroundColor: AppColors.backgroundTheme,
          ),
        ]),
        css('.loading-spinner', [
          css('&').styles(
            display: Display.flex,
            flexDirection: FlexDirection.column,
            justifyContent: JustifyContent.center,
            alignItems: AlignItems.center,
            textAlign: TextAlign.center,
          ),
        ]),
      ];
}
