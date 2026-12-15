import 'package:cross_website/content/site_content.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Grid of our own products, shared by the home page and /products.
/// Styles live in web/styles/site.css (`.x-products`).
class ProductList extends StatelessComponent {
  const ProductList({required this.products, required this.lang, super.key});

  final List<OwnProduct> products;
  final String lang;

  @override
  Component build(BuildContext context) {
    String t(L text) => tx(text, lang);
    return ul(classes: 'x-products', [
      for (final item in products)
        li([
          a(
            classes: 'x-product',
            href: item.url.startsWith('/') ? localPath(item.url, lang) : item.url,
            // Apps on their own domains open in a new tab; detail pages on
            // crosstechedu.com open in place.
            target: item.url.startsWith(sisterSite) || item.url.startsWith('/') ? null : Target.blank,
            attributes: item.url.startsWith(sisterSite) || item.url.startsWith('/') ? null : {'rel': 'noopener'},
            [
              img(
                src: item.cover,
                alt: '${item.name}: ${t(item.tagline)}',
                width: 1200,
                height: 630,
                loading: MediaLoading.lazy,
              ),
              div(classes: 'x-product-top', [
                h3([Component.text(item.name)]),
                span(classes: 'x-status', [Component.text(t(item.status))]),
              ]),
              p(classes: 'x-tagline', [Component.text(t(item.tagline))]),
              p([Component.text(t(item.body))]),
            ],
          ),
          if (item.androidUrl case final url?)
            a(
              classes: 'x-product-store',
              href: url,
              target: Target.blank,
              attributes: {
                'rel': 'noopener',
                'aria-label': '${item.name} · Google Play (Android)',
              },
              [Component.text('Google Play · Android')],
            ),
        ]),
    ]);
  }
}
