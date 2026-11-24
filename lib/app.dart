import 'package:cross_website/components/seo.dart';
import 'package:cross_website/constants/app_colors.dart';
import 'package:cross_website/pages/about_new.dart';
import 'package:cross_website/pages/admin.dart';
import 'package:cross_website/pages/legacy_page.dart';
import 'package:cross_website/pages/privacy.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'pages/home.dart';

/// The site shell. Rendered on the server only: every route is pre-rendered
/// to static HTML, and just the interactive pieces hydrate in the browser
/// (`@client` components: SiteHeader, SiteCookieBanner and LegacyPage). This
/// keeps the client JavaScript to what those pieces need.
class App extends StatelessComponent {
  const App({this.careerJobs = const [], this.careersErrorMessage});

  /// Job listings fetched once, server-side, in `main.server.dart` (static
  /// mode: baked in at build time).
  final List<Map<String, String>> careerJobs;
  final String? careersErrorMessage;

  @override
  Component build(BuildContext context) {
    Route page(SeoPage seo, Component child,
            {double priority = 0.8, ChangeFreq freq = ChangeFreq.monthly}) =>
        Route(
          path: seo.path,
          title: seo.title,
          settings: RouteSettings(changeFreq: freq, priority: priority),
          builder: (context, state) => child,
        );

    return div(classes: 'main', [
      Router(
        routes: [
          page(SeoPages.home, const Home(lang: 'en'), priority: 1.0),
          page(SeoPages.homeVi, const Home(lang: 'vi'), priority: 1.0),
          page(SeoPages.about, const AboutNew(lang: 'en')),
          page(SeoPages.aboutVi, const AboutNew(lang: 'vi')),
          page(SeoPages.privacy, const Privacy(lang: 'en'),
              priority: 0.3, freq: ChangeFreq.yearly),
          page(SeoPages.privacyVi, const Privacy(lang: 'vi'),
              priority: 0.3, freq: ChangeFreq.yearly),
          Route(
            path: '/careers',
            title: SeoPages.careers.title,
            builder: (context, state) => LegacyPage(
              page: 'careers',
              jobs: careerJobs,
              errorMessage: careersErrorMessage,
            ),
          ),
          Route(
            path: '/adminQuyenAnh',
            title: SeoPages.admin.title,
            builder: (context, state) => const Admin(),
          ),
          page(SeoPages.gplxPolicy, const LegacyPage(page: 'gplx-policy'),
              priority: 0.3, freq: ChangeFreq.yearly),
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
