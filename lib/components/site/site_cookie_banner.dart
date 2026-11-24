import 'package:cross_website/content/site_content.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:universal_web/web.dart' as web;

/// Cookie notice for the redesigned pages. Styles live in web/styles/site.css.
///
/// A client island that renders nothing on the server: the browser decides
/// whether to show it from the `cookie_consent` cookie, which the older pages
/// read too (see LanguageManager).
@client
class SiteCookieBanner extends StatefulComponent {
  const SiteCookieBanner({required this.lang, super.key});

  final String lang;

  @override
  State<SiteCookieBanner> createState() => _SiteCookieBannerState();
}

class _SiteCookieBannerState extends State<SiteCookieBanner> {
  bool _show = false;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) return;
    final decided = web.document.cookie
        .split(';')
        .any((c) => c.trim().startsWith('cookie_consent='));
    // Show after the first build so hydration matches the server HTML.
    if (!decided) Future.microtask(() => setState(() => _show = true));
  }

  void _decide(bool accepted) {
    web.document.cookie =
        'cookie_consent=$accepted; path=/; max-age=${365 * 24 * 60 * 60}';
    setState(() => _show = false);
  }

  @override
  Component build(BuildContext context) {
    if (!_show) return const Component.empty();
    final lang = component.lang;
    String t(L text) => tx(text, lang);
    return div(classes: 'x-cookie', attributes: {
      'role': 'region',
      'aria-label': t(CookieText.label),
    }, [
      p([
        Component.text('${t(CookieText.body)} '),
        a(href: localPath('/privacy', lang), [Component.text(t(CookieText.more))]),
      ]),
      div(classes: 'x-cookie-actions', [
        button(onClick: () => _decide(false), [Component.text(t(CookieText.decline))]),
        button(
          classes: 'is-primary',
          onClick: () => _decide(true),
          [Component.text(t(CookieText.accept))],
        ),
      ]),
    ]);
  }
}
