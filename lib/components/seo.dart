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
  String lang,
  String title,
  String description,
  bool noIndex,
});

/// Pages that exist in every site language, keyed by English path.
const translatedPaths = ['/', '/products', '/about', '/blog', '/privacy'];

typedef _Meta = ({String title, String description});

const _meta = <String, Map<String, _Meta>>{
  '/': {
    'en': (
      title: 'Cross Tech Edu | Software Development & EdTech Company in Vietnam',
      description: 'Hanoi software company building web apps, mobile apps, AI '
          'tools and learning platforms for businesses and schools. Developers '
          'from 300 USD/month.',
    ),
    'vi': (
      title: 'Cross Tech Edu | Công ty phát triển phần mềm & EdTech tại Việt Nam',
      description: 'Công ty phần mềm tại Hà Nội: web app, mobile app, công cụ AI '
          'và nền tảng học tập cho doanh nghiệp, trường học. Lập trình viên từ '
          '6 triệu đ/tháng.',
    ),
    'ja': (
      title: 'Cross Tech Edu｜ベトナムのオフショア開発・EdTech企業',
      description: 'ハノイのソフトウェア開発会社。企業・学校向けにWebアプリ、'
          'モバイルアプリ、AIツール、学習プラットフォームを開発。エンジニア月額300米ドルから。',
    ),
    'ko': (
      title: 'Cross Tech Edu | 베트남 소프트웨어 개발·에듀테크 회사',
      description: '하노이의 소프트웨어 개발사. 기업과 학교를 위한 웹 앱, 모바일 '
          '앱, AI 도구, 학습 플랫폼을 만듭니다. 개발자 월 300달러부터.',
    ),
  },
  '/products': {
    'en': (
      title: 'Our Products: Learning, Family and Web Apps | Cross Tech Edu',
      description: 'Apps built and run by Cross Tech Edu: GPLX driving theory, '
          'Fast Notes, FamHub, Gia Phả Việt family tree, Jobs Analysis, Random '
          'Ăn, Punch Calm and more.',
    ),
    'vi': (
      title: 'Sản phẩm tự phát triển | Cross Tech Edu',
      description: 'Ứng dụng do Cross Tech Edu tự xây dựng và vận hành: ôn thi '
          'GPLX, Fast Notes, FamHub, Gia Phả Việt, Jobs Analysis, Random Ăn, '
          'Punch Calm và nhiều hơn nữa.',
    ),
    'ja': (
      title: '自社製品｜学習・家族・Webアプリ｜Cross Tech Edu',
      description: 'Cross Tech Eduが開発・運営するアプリ：運転免許学科対策GPLX、'
          'Fast Notes、FamHub、家系図Gia Phả Việt、Jobs Analysisなど。',
    ),
    'ko': (
      title: '자체 제품: 학습·가족·웹 앱 | Cross Tech Edu',
      description: 'Cross Tech Edu가 직접 만들고 운영하는 앱: 운전면허 이론 GPLX, '
          'Fast Notes, FamHub, 가계도 Gia Phả Việt, Jobs Analysis 등.',
    ),
  },
  '/about': {
    'en': (
      title: 'About Cross Tech Edu | Software & EdTech Team in Hanoi',
      description: 'Meet the Hanoi team behind Cross Tech Edu: software for '
          'Vingroup, GMO, Prudential and UDIKA, our own apps, and free AI guides.',
    ),
    'vi': (
      title: 'Về Cross Tech Edu | Đội ngũ phần mềm & EdTech tại Hà Nội',
      description: 'Đội ngũ Cross Tech Edu tại Hà Nội: phần mềm cho Vingroup, GMO, '
          'Prudential, UDIKA, sản phẩm riêng và hướng dẫn AI miễn phí.',
    ),
    'ja': (
      title: 'Cross Tech Eduについて｜ハノイのソフトウェア・EdTechチーム',
      description: 'Vingroup、GMO、Prudential、UDIKAなどの開発実績、自社アプリ、'
          '無料AIガイド。Cross Tech Eduのハノイのチームを紹介します。',
    ),
    'ko': (
      title: 'Cross Tech Edu 소개 | 하노이 소프트웨어·에듀테크 팀',
      description: 'Vingroup, GMO, Prudential, UDIKA 개발 실적, 자체 앱, 무료 AI '
          '가이드까지. Cross Tech Edu 하노이 팀을 소개합니다.',
    ),
  },
  '/blog': {
    'en': (
      title: 'Blog: Building Learning Apps and Software | Cross Tech Edu',
      description: 'Articles from the Cross Tech Edu team in Hanoi on building '
          'learning apps such as Kigo English, and on the software we make for '
          'clients.',
    ),
    'vi': (
      title: 'Blog: Xây dựng ứng dụng học tập và phần mềm | Cross Tech Edu',
      description: 'Bài viết của đội ngũ Cross Tech Edu tại Hà Nội về xây dựng '
          'ứng dụng học tập như Kigo English và phần mềm cho khách hàng.',
    ),
    'ja': (
      title: 'ブログ｜学習アプリとソフトウェア開発｜Cross Tech Edu',
      description: 'Kigo Englishなどの学習アプリや受託開発について、Cross Tech '
          'Eduのハノイのチームが書いた記事。',
    ),
    'ko': (
      title: '블로그: 학습 앱과 소프트웨어 개발 | Cross Tech Edu',
      description: 'Kigo English 같은 학습 앱과 고객용 소프트웨어 개발에 대해 '
          'Cross Tech Edu 하노이 팀이 쓴 글.',
    ),
  },
  '/privacy': {
    'en': (
      title: 'Website Privacy Notice | Cross Tech Edu',
      description: 'Which cookies the Cross Tech Edu website sets, what we do '
          'not track, and how we handle messages you send us.',
    ),
    'vi': (
      title: 'Thông báo quyền riêng tư | Cross Tech Edu',
      description: 'Website Cross Tech Edu đặt những cookie nào, không theo dõi '
          'gì, và cách chúng tôi xử lý tin nhắn bạn gửi.',
    ),
    'ja': (
      title: 'プライバシーについて｜Cross Tech Edu',
      description: 'Cross Tech EduのWebサイトが使うCookie、行わないトラッキング、'
          'お問い合わせ内容の取り扱いについて。',
    ),
    'ko': (
      title: '개인정보 안내 | Cross Tech Edu',
      description: 'Cross Tech Edu 웹사이트가 사용하는 쿠키, 하지 않는 추적, 보내 '
          '주신 문의의 처리 방법을 안내합니다.',
    ),
  },
};

/// SEO entry for a translated page ([enPath] is one of [translatedPaths]).
SeoPage seoPage(String enPath, String lang) {
  final m = _meta[enPath]![lang]!;
  return (
    path: localPath(enPath, lang),
    lang: lang,
    title: m.title,
    description: m.description,
    noIndex: false,
  );
}

/// Pages that exist in English only.
abstract final class SeoPages {
  // Careers is hidden from the navigation for now, so keep it out of search.
  static const SeoPage careers = (
    path: '/careers',
    lang: 'en',
    title: 'Careers | Cross Tech Edu',
    description: 'Open positions at Cross Tech Edu in Hanoi.',
    noIndex: true,
  );

  static const SeoPage admin = (
    path: '/adminQuyenAnh',
    lang: 'en',
    title: 'Admin | Cross Tech Edu',
    description: 'Internal administration page.',
    noIndex: true,
  );

  static const SeoPage gplxPolicy = (
    path: '/gplx/policy',
    lang: 'en',
    title: 'GPLX App Privacy Policy | Cross Tech Edu',
    description:
        'Privacy policy for the GPLX driving licence practice app by Cross '
            'Technology and Education.',
    noIndex: false,
  );
}

/// Writes the page's language, description, robots, canonical, hreflang and
/// social tags into the document, plus its JSON-LD.
class PageSeo extends StatelessComponent {
  const PageSeo(
    this.page, {
    this.enPath,
    this.alternates,
    this.ogType = 'website',
    this.image,
    this.jsonLd,
    super.key,
  });

  final SeoPage page;

  /// The English path of a translated page; null for English-only pages.
  final String? enPath;

  /// hreflang alternates as language code (or `x-default`) to site path, for
  /// pages that exist in only some languages, such as blog articles. When
  /// null, a page with [enPath] links all [siteLangs].
  final Map<String, String>? alternates;

  /// `og:type`: `website`, or `article` for blog posts.
  final String ogType;

  /// Absolute URL of the social share image; defaults to the site image.
  final String? image;

  /// JSON-LD for the page; overrides the built-in one for [enPath].
  final String? jsonLd;

  @override
  Component build(BuildContext context) {
    final url = '$siteUrl${page.path}';
    final enPath = this.enPath;
    final ld = jsonLd ?? (enPath == null ? null : _jsonLd(enPath, page.lang));
    final ogImage = image ?? _ogImage;
    final alternates = this.alternates ??
        (enPath == null
            ? const <String, String>{}
            : {
                for (final code in siteLangs) code: localPath(enPath, code),
                'x-default': enPath,
              });
    return Component.fragment([
      Document.html(attributes: {'lang': page.lang}),
      Document.head(
        meta: {
          'description': page.description,
          'robots': page.noIndex ? 'noindex, nofollow' : 'index, follow',
          'twitter:card': 'summary_large_image',
          'twitter:title': page.title,
          'twitter:description': page.description,
          'twitter:image': ogImage,
        },
        children: [
          link(id: 'canonical', rel: 'canonical', href: url),
          for (final MapEntry(key: code, value: path) in alternates.entries)
            link(
              id: code == 'x-default' ? 'alt-default' : 'alt-$code',
              rel: 'alternate',
              href: '$siteUrl$path',
              attributes: {'hreflang': code},
            ),
          _property('og-type', 'og:type', ogType),
          _property('og-site-name', 'og:site_name', siteName),
          _property('og-title', 'og:title', page.title),
          _property('og-description', 'og:description', page.description),
          _property('og-url', 'og:url', url),
          _property('og-image', 'og:image', ogImage),
          if (image == null) ...[
            _property('og-image-width', 'og:image:width', '1200'),
            _property('og-image-height', 'og:image:height', '630'),
          ],
          _property('og-image-alt', 'og:image:alt', page.title),
          _property('og-locale', 'og:locale', ogLocales[page.lang]!),
          for (final code in alternates.keys)
            if (code != page.lang && ogLocales.containsKey(code))
              _property(
                  'og-locale-$code', 'og:locale:alternate', ogLocales[code]!),
          if (ld != null)
            script(
              id: 'page-ld',
              attributes: {'type': 'application/ld+json'},
              content: ld,
            ),
        ],
      ),
    ]);
  }

  static Component _property(String id, String property, String content) =>
      meta(id: id, attributes: {'property': property, 'content': content});
}

const _orgId = '$siteUrl/#organization';

/// JSON-LD `@id` of the company, for pages that build their own JSON-LD.
const organizationId = _orgId;

final _organization = {
  '@type': ['Organization', 'ProfessionalService'],
  '@id': _orgId,
  'name': 'Cross Tech Edu',
  'legalName': 'CROSS TECH & EDU CO., LTD',
  'alternateName': ['Cross Technology and Education', 'CROSS TECH & EDU'],
  'url': '$siteUrl/',
  'logo': '$siteUrl/icons/cross-512.png',
  'image': _ogImage,
  'description': _meta['/']!['en']!.description,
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
  'availableLanguage': ['en', 'vi', 'ja', 'ko'],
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

/// JSON-LD for a translated page, by its English path and language.
String? _jsonLd(String enPath, String lang) {
  String t(L text) => tx(text, lang);
  final url = '$siteUrl${localPath(enPath, lang)}';
  final title = _meta[enPath]![lang]!.title;
  final website = {
    '@type': 'WebSite',
    '@id': '$siteUrl/#website',
    'url': '$siteUrl/',
    'name': siteName,
    'inLanguage': siteLangs,
    'publisher': {'@id': _orgId},
  };
  final breadcrumb = {
    '@type': 'BreadcrumbList',
    'itemListElement': [
      {
        '@type': 'ListItem',
        'position': 1,
        'name': t(NavText.homeCrumb),
        'item': '$siteUrl${localPath('/', lang)}',
      },
      if (enPath != '/')
        {
          '@type': 'ListItem',
          'position': 2,
          'name': title.split(RegExp(r' ?[|｜] ?')).first,
          'item': url,
        },
    ],
  };

  return switch (enPath) {
    '/' => jsonEncode({
        '@context': 'https://schema.org',
        '@graph': [
          _organization,
          website,
          {
            '@type': 'WebPage',
            '@id': '$url#webpage',
            'url': url,
            'name': title,
            'isPartOf': {'@id': '$siteUrl/#website'},
            'about': {'@id': _orgId},
            'inLanguage': lang,
          },
          {
            '@type': 'ItemList',
            'name': t(ServicesText.title),
            'itemListElement': [
              for (final (i, s) in services.indexed)
                {
                  '@type': 'ListItem',
                  'position': i + 1,
                  'item': {
                    '@type': 'Service',
                    'name': t(s.title),
                    'description': t(s.body),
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
                  'name': t(f.q),
                  'acceptedAnswer': {'@type': 'Answer', 'text': t(f.a)},
                },
            ],
          },
        ],
      }),
    '/about' => jsonEncode({
        '@context': 'https://schema.org',
        '@graph': [
          _organization,
          {
            '@type': 'AboutPage',
            '@id': '$url#webpage',
            'url': url,
            'name': title,
            'about': {'@id': _orgId},
            'inLanguage': lang,
          },
          breadcrumb,
        ],
      }),
    '/products' => jsonEncode({
        '@context': 'https://schema.org',
        '@graph': [
          {
            '@type': 'CollectionPage',
            '@id': '$url#webpage',
            'url': url,
            'name': title,
            'about': {'@id': _orgId},
            'inLanguage': lang,
            'mainEntity': {
              '@type': 'ItemList',
              'itemListElement': [
                for (final (i, p) in ownProducts.indexed)
                  {
                    '@type': 'ListItem',
                    'position': i + 1,
                    'item': {
                      '@type': 'SoftwareApplication',
                      'name': p.name,
                      'description': t(p.body),
                      'url': p.url,
                      'image': '$siteUrl${p.cover}',
                      'applicationCategory': p.status == onAppStore
                          ? 'MobileApplication'
                          : 'WebApplication',
                      'operatingSystem':
                          p.status == onAppStore ? 'iOS' : 'Web browser',
                      'author': {'@id': _orgId},
                    },
                  },
              ],
            },
          },
          breadcrumb,
        ],
      }),
    '/privacy' => jsonEncode({
        '@context': 'https://schema.org',
        '@graph': [
          {
            '@type': 'WebPage',
            '@id': '$url#webpage',
            'url': url,
            'name': title,
            'publisher': {'@id': _orgId},
            'inLanguage': lang,
          },
          breadcrumb,
        ],
      }),
    _ => null,
  };
}
