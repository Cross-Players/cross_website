import 'package:cross_website/constants/blog_links.dart';
import 'package:cross_website/constants/theme_toogle.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/language/language_manager.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

/// Sticky header for the redesigned pages. Styles live in web/styles/site.css.
class SiteHeader extends StatefulComponent {
  const SiteHeader({super.key});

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
    final lang = context.watch(LanguageManager.selectedLanguageProvider);

    final links = <({String label, String href})>[
      (label: tx(NavText.about, lang), href: '/about'),
      (label: tx(NavText.services, lang), href: '/#services'),
      (label: tx(NavText.work, lang), href: '/#work'),
      (label: tx(NavText.learn, lang), href: '/#learn'),
      (label: blogLabel(lang), href: blogUrl(lang)),
    ];

    return header(classes: _open ? 'x-header is-open' : 'x-header', [
      a(classes: 'x-skip', href: '#main', [Component.text(tx(NavText.skip, lang))]),
      div(classes: 'x-bar', [
        a(classes: 'x-brand', href: '/', attributes: {
          'aria-label': 'Cross Tech Edu home',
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
          select(
            classes: 'x-lang',
            attributes: {'aria-label': tx(NavText.language, lang)},
            onChange: (values) {
              if (values.isEmpty) return;
              final value = values.first;
              context
                  .read(LanguageManager.selectedLanguageProvider.notifier)
                  .state = value;
              LanguageManager.saveLanguage(value, context);
            },
            [
              for (final entry in LanguageManager.languages.entries)
                option(
                  attributes: {
                    'value': entry.key,
                    if (entry.key == lang) 'selected': '',
                  },
                  [Component.text(entry.value)],
                ),
            ],
          ),
          const ThemeToggle(),
          a(
            classes: 'x-btn x-btn-primary x-cta',
            href: '/#contact',
            [Component.text(tx(NavText.contact, lang))],
          ),
          button(
            classes: 'x-menu-btn',
            attributes: {
              'aria-label': tx(NavText.menu, lang),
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
