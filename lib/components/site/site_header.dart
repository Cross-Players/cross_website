import 'package:cross_website/constants/blog_links.dart';
import 'package:cross_website/constants/theme_toogle.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Sticky header for the redesigned pages. Styles live in web/styles/site.css.
///
/// A client island: it hydrates on its own (menu toggle, theme toggle), so
/// the rest of the page stays static HTML. The language switch is a pair of
/// links between the English and Vietnamese URLs of the same page.
@client
class SiteHeader extends StatefulComponent {
  const SiteHeader({required this.lang, required this.path, super.key});

  /// `en` or `vi`.
  final String lang;

  /// The current page's English path, e.g. `/` or `/about`.
  final String path;

  @override
  State<SiteHeader> createState() => _SiteHeaderState();
}

class _SiteHeaderState extends State<SiteHeader> {
  bool _open = false;

  void _close() {
    if (_open) setState(() => _open = false);
  }

  @override
  Component build(BuildContext context) {
    final lang = component.lang;
    String t(L text) => tx(text, lang);
    String to(String path) => localPath(path, lang);

    final links = <({String label, String href})>[
      (label: t(NavText.about), href: to('/about')),
      (label: t(NavText.services), href: to('/#services')),
      (label: t(NavText.work), href: to('/#work')),
      (label: t(NavText.learn), href: to('/#learn')),
      (label: blogLabel(lang), href: blogUrl(lang)),
    ];

    return header(classes: _open ? 'x-header is-open' : 'x-header', [
      a(classes: 'x-skip', href: '#main', [Component.text(t(NavText.skip))]),
      div(classes: 'x-bar', [
        a(classes: 'x-brand', href: to('/'), attributes: {
          'aria-label': t(NavText.home),
        }, [
          img(src: '/images/x_cross_240.webp', alt: '', width: 40, height: 40),
          span([Component.text('Cross Tech Edu')]),
        ]),
        nav(
          classes: 'x-nav',
          id: 'site-nav',
          attributes: {'aria-label': 'Main'},
          [
            for (final link in links)
              a(
                href: link.href,
                events: {'click': (_) => _close()},
                [Component.text(link.label)],
              ),
          ],
        ),
        div(classes: 'x-tools', [
          div(classes: 'x-langs', attributes: {
            'role': 'group',
            'aria-label': t(NavText.language),
          }, [
            for (final code in siteLangs)
              a(
                href: localPath(component.path, code),
                attributes: {
                  'hreflang': code,
                  'lang': code,
                  if (code == lang) 'aria-current': 'true',
                  'title': code == 'vi' ? 'Tiếng Việt' : 'English',
                },
                [Component.text(code.toUpperCase())],
              ),
          ]),
          const ThemeToggle(),
          a(
            classes: 'x-btn x-btn-primary x-cta',
            href: to('/#contact'),
            [Component.text(t(NavText.contact))],
          ),
          button(
            classes: 'x-menu-btn',
            attributes: {
              'aria-label': t(NavText.menu),
              'aria-expanded': '$_open',
              'aria-controls': 'site-nav',
            },
            onClick: () => setState(() => _open = !_open),
            [
              RawText(_open
                  ? '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18"/></svg>'
                  : '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg>'),
            ],
          ),
        ]),
      ]),
    ]);
  }
}
