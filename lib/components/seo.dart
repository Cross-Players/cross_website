import 'dart:convert';

import 'package:cross_website/content/site_content.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Public origin of the site, used for canonical and Open Graph URLs.
const siteUrl = 'https://www.crosstechedu.site';
const siteName = 'Cross Tech Edu';
const _ogImage = '$siteUrl/images/og-cross-tech-edu.png';

typedef SeoPage = ({
  String path,
  String title,
  String description,
  bool noIndex,
});

/// Title and description of every route, in one place. The router reads the
/// titles (`Route.title`), and each page renders [PageSeo] with its entry.
abstract final class SeoPages {
  static const SeoPage home = (
    path: '/',
    title: 'Cross Tech Edu | Software Development & EdTech Company in Vietnam',
    description:
        'Hanoi software company building web apps, mobile apps, AI tools and '
            'learning platforms for businesses and schools. Developers from '
            '300 USD/month.',
    noIndex: false,
  );

  static const SeoPage about = (
    path: '/about',
    title: 'About Cross Tech Edu | Software & EdTech Team in Hanoi',
    description:
        'Meet the Hanoi team behind Cross Tech Edu: software for Vingroup, '
            'GMO and Prudential, our own learning apps, and free AI guides.',
    noIndex: false,
  );

  // Careers is hidden from the navigation for now, so keep it out of search.
  static const SeoPage careers = (
    path: '/careers',
    title: 'Careers | Cross Tech Edu',
    description:
        'Open positions at Cross Technology and Education. Join our team.',
    noIndex: true,
  );

  static const SeoPage admin = (
    path: '/adminQuyenAnh',
    title: 'Admin | Cross Tech Edu',
    description: 'Internal administration page.',
    noIndex: true,
  );

  static const SeoPage privacy = (
    path: '/privacy',
    title: 'Website Privacy Notice | Cross Tech Edu',
    description:
        'Which cookies the Cross Tech Edu website sets, what we do not track, '
            'and how we handle messages you send us.',
    noIndex: false,
  );

  static const SeoPage gplxPolicy = (
    path: '/gplx/policy',
    title: 'GPLX App Privacy Policy | Cross Tech Edu',
    description:
        'Privacy policy for the GPLX driving licence practice app by Cross '
            'Technology and Education.',
    noIndex: false,
  );
}

/// Writes the page's description, robots, canonical and social tags into
/// `<head>`. Tags carry an `id` (or a `name`) so client-side navigation
/// replaces them instead of adding duplicates.
class PageSeo extends StatelessComponent {
  const PageSeo(this.page, {super.key});

  final SeoPage page;

  @override
  Component build(BuildContext context) {
    final url = '$siteUrl${page.path}';
    return Document.head(
      meta: {
        'description': page.description,
        'robots': page.noIndex ? 'noindex, nofollow' : 'index, follow',
        'twitter:card': 'summary_large_image',
        'twitter:title': page.title,
        'twitter:description': page.description,
        'twitter:image': _ogImage,
      },
      children: [
        link(id: 'canonical', rel: 'canonical', href: url),
        _property('og-type', 'og:type', 'website'),
        _property('og-site-name', 'og:site_name', siteName),
        _property('og-title', 'og:title', page.title),
        _property('og-description', 'og:description', page.description),
        _property('og-url', 'og:url', url),
        _property('og-image', 'og:image', _ogImage),
        _property('og-image-width', 'og:image:width', '1200'),
        _property('og-image-height', 'og:image:height', '630'),
        _property('og-locale', 'og:locale', 'en_US'),
        _property('og-locale-alt', 'og:locale:alternate', 'vi_VN'),
        _property('og-image-alt', 'og:image:alt', page.title),
        if (_jsonLd[page.path] case final ld?)
          script(
            id: 'page-ld',
            attributes: {'type': 'application/ld+json'},
            content: ld,
          ),
      ],
    );
  }

  static Component _property(String id, String property, String content) =>
      meta(id: id, attributes: {'property': property, 'content': content});
}

const _orgId = '$siteUrl/#organization';

final _organization = {
  '@type': ['Organization', 'ProfessionalService'],
  '@id': _orgId,
  'name': 'Cross Tech Edu',
  'legalName': 'CROSS TECH & EDU CO., LTD.',
  'alternateName': ['Cross Technology and Education', 'CROSS TECH & EDU'],
  'url': '$siteUrl/',
  'logo': '$siteUrl/icons/cross-512.png',
  'image': _ogImage,
  'description': SeoPages.home.description,
  'email': Contact.email,
  'telephone': Contact.phoneE164,
  'priceRange': '\$',
  'address': {
    '@type': 'PostalAddress',
    'streetAddress': 'No. 24 - K7, Ciputra Urban Area, Phu Thuong Ward',
    'addressLocality': 'Hanoi',
    'addressCountry': 'VN',
  },
  'areaServed': ['VN', 'JP', 'KR', 'EU'],
  'knowsAbout': [
    'Software development',
    'Mobile app development',
    'Web development',
    'Educational technology',
    'E-learning platforms',
    'Artificial intelligence',
    'Retrieval-augmented generation',
  ],
  'founder': {'@type': 'Person', 'name': 'Nguyen Quyen Anh'},
  // The same company's site with the blog, pricing and product pages.
  'sameAs': [
    'https://www.crosstechedu.com/',
    for (final s in socialLinks) s.url,
  ],
};

final _website = {
  '@type': 'WebSite',
  '@id': '$siteUrl/#website',
  'url': '$siteUrl/',
  'name': siteName,
  'inLanguage': ['en', 'vi'],
  'publisher': {'@id': _orgId},
};

/// JSON-LD per path. Only English, since that is what the server renders.
final _jsonLd = <String, String>{
  '/': jsonEncode({
    '@context': 'https://schema.org',
    '@graph': [
      _organization,
      _website,
      {
        '@type': 'WebPage',
        '@id': '$siteUrl/#webpage',
        'url': '$siteUrl/',
        'name': SeoPages.home.title,
        'isPartOf': {'@id': '$siteUrl/#website'},
        'about': {'@id': _orgId},
        'inLanguage': 'en',
      },
      {
        '@type': 'ItemList',
        'name': 'Software development services',
        'itemListElement': [
          for (final (i, s) in services.indexed)
            {
              '@type': 'ListItem',
              'position': i + 1,
              'item': {
                '@type': 'Service',
                'name': s.title.en,
                'description': s.body.en,
                'provider': {'@id': _orgId},
              },
            },
        ],
      },
      {
        '@type': 'FAQPage',
        'mainEntity': [
          for (final f in faqs)
            {
              '@type': 'Question',
              'name': f.q.en,
              'acceptedAnswer': {'@type': 'Answer', 'text': f.a.en},
            },
        ],
      },
    ],
  }),
  '/about': jsonEncode({
    '@context': 'https://schema.org',
    '@graph': [
      _organization,
      {
        '@type': 'AboutPage',
        '@id': '$siteUrl/about#webpage',
        'url': '$siteUrl/about',
        'name': SeoPages.about.title,
        'about': {'@id': _orgId},
        'inLanguage': 'en',
      },
      {
        '@type': 'BreadcrumbList',
        'itemListElement': [
          {'@type': 'ListItem', 'position': 1, 'name': 'Home', 'item': '$siteUrl/'},
          {'@type': 'ListItem', 'position': 2, 'name': 'About', 'item': '$siteUrl/about'},
        ],
      },
    ],
  }),
};
