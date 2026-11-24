import 'package:cross_website/constants/blog_links.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/language/language_manager.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

/// Footer for the redesigned pages. Styles live in web/styles/site.css.
class SiteFooter extends StatelessComponent {
  const SiteFooter({super.key});

  @override
  Component build(BuildContext context) {
    final lang = context.watch(LanguageManager.selectedLanguageProvider);
    Component link(String label, String href, {bool external = false}) => li([
          a(
            href: href,
            attributes: external ? {'rel': 'noopener'} : null,
            [Component.text(label)],
          ),
        ]);

    return footer(classes: 'x-footer', [
      div(classes: 'x-foot', [
        div(classes: 'x-foot-brand', [
          img(src: '/images/x_cross_240.webp', alt: 'Cross Tech Edu logo', width: 48, height: 48),
          p([Component.text(tx(FooterText.tagline, lang))]),
          // ignore: prefer_html_methods
          Component.element(tag: 'address', children: [Component.text(tx(Contact.address, lang))]),
        ]),
        nav(attributes: {'aria-label': tx(FooterText.company, lang)}, [
          h2([Component.text(tx(FooterText.company, lang))]),
          ul([
            link(tx(NavText.about, lang), '/about'),
            link(tx(NavText.services, lang), '/#services'),
            link(tx(NavText.work, lang), '/#work'),
            link(tx(FooterText.privacy, lang), '/privacy'),
            link(tx(FooterText.gplxPolicy, lang), '/gplx/policy'),
          ]),
        ]),
        nav(attributes: {'aria-label': tx(FooterText.explore, lang)}, [
          h2([Component.text(tx(FooterText.explore, lang))]),
          ul([
            link(blogLabel(lang), blogUrl(lang)),
            link(tx(FooterText.pricing, lang), tx(PricingText.url, lang)),
            link(tx(FooterText.products, lang),
                lang == 'vi' ? '$sisterSite/projects/' : '$sisterSite/en/projects/'),
            link('crosstechedu.com', '$sisterSite/'),
          ]),
        ]),
        div([
          h2([Component.text(tx(FooterText.contact, lang))]),
          ul([
            link(Contact.email, 'mailto:${Contact.email}'),
            link(Contact.phoneDisplay, 'tel:${Contact.phoneE164}'),
            for (final s in socialLinks) link(s.name, s.url, external: true),
          ]),
        ]),
      ]),
      div(classes: 'x-legal', [
        span([
          Component.text(
              '© ${DateTime.now().year} ${tx(FooterText.legal, lang)}. ${tx(FooterText.rights, lang)}'),
        ]),
        span([Component.text(tx(Contact.hoursShort, lang))]),
      ]),
    ]);
  }
}
