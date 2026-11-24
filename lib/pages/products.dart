import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/product_list.dart';
import 'package:cross_website/components/site/site_cookie_banner.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Every product we build and run ourselves. Styles live in
/// web/styles/site.css (`.x-*` classes).
class Products extends StatelessComponent {
  const Products({required this.lang, super.key});

  /// Site language code, from the route.
  final String lang;

  @override
  Component build(BuildContext context) {
    String t(L text) => tx(text, lang);
    final onStore = ownProducts.where((item) => item.status == onAppStore).length;
    final live = ownProducts.where((item) => item.status == onWeb).length;

    return div(classes: 'x-page x-products-page', [
      PageSeo(seoPage('/products', lang), enPath: '/products'),
      SiteHeader(lang: lang, path: '/products'),
      main_(id: 'main', [
        section(classes: 'x-hero', attributes: {'aria-labelledby': 'products-title'}, [
          div(classes: 'x-wrap', [
            div(classes: 'x-hero-copy x-products-hero', [
              p(classes: 'x-kicker', [Component.text(t(ProductsPageText.kicker))]),
              h1(id: 'products-title', [Component.text(t(ProductsPageText.title))]),
              p(classes: 'x-lead', [Component.text(t(ProductsPageText.lead))]),
            ]),
            div(classes: 'x-facts', [
              for (final (value, label) in [
                ('${ownProducts.length}', ProductsPageText.countLabel),
                ('$onStore', ProductsPageText.storeLabel),
                ('$live', ProductsPageText.webLabel),
              ])
                div(classes: 'x-fact', [
                  strong([Component.text(value)]),
                  span([Component.text(t(label))]),
                ]),
            ]),
          ]),
        ]),
        section(id: 'products', classes: 'x-sec', attributes: {'aria-labelledby': 'list-title'}, [
          div(classes: 'x-wrap', [
            div(classes: 'x-head', [
              h2(id: 'list-title', [Component.text(t(ProductsPageText.listTitle))]),
            ]),
            ProductList(products: ownProducts, lang: lang),
          ]),
        ]),
        section(id: 'contact', classes: 'x-sec x-contact', attributes: {'aria-labelledby': 'contact-title'}, [
          div(classes: 'x-wrap x-contact-grid', [
            div([
              h2(id: 'contact-title', [Component.text(t(ProductsPageText.contactTitle))]),
              p([Component.text(t(ContactText.body))]),
            ]),
            ul(classes: 'x-channels', [
              li([
                a(classes: 'x-channel', href: 'mailto:${Contact.email}', [
                  div([span([Component.text(t(ContactText.email))]), strong([Component.text(Contact.email)])]),
                ]),
              ]),
              li([
                a(classes: 'x-channel', href: Contact.zalo, target: Target.blank, attributes: {'rel': 'noopener'}, [
                  div([span([Component.text('Zalo')]), strong([Component.text(t(ContactText.zalo))])]),
                ]),
              ]),
            ]),
          ]),
        ]),
      ]),
      SiteFooter(lang: lang),
      SiteCookieBanner(lang: lang),
    ]);
  }
}
