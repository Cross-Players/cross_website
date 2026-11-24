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
            href: item.url,
            // Apps on their own domains open in a new tab; detail pages on
            // crosstechedu.com open in place.
            target: item.url.startsWith(sisterSite) ? null : Target.blank,
            attributes: item.url.startsWith(sisterSite) ? null : {'rel': 'noopener'},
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
        ]),
    ]);
  }
}
