/// The small-business AI guides live on the sister site www.crosstechedu.com
/// (Vietnamese at /blog/, English at /en/blog/). These links are the
/// backlinks from this site to them. This site's own blog is at /blog
/// (posts in content/blog/); the header and footer Blog links point there.
///
/// The strings are kept here rather than in lib/locales/translations.csv,
/// because that CSV is overwritten from Google Sheets by
/// `dart run bin/fetch_translations.dart`.
library;

const blogSiteUrl = 'https://www.crosstechedu.com';

/// Vietnamese readers get the Vietnamese blog; everyone else the English one.
bool _vi(String lang) => lang == 'vi';

String blogUrl(String lang) =>
    _vi(lang) ? '$blogSiteUrl/blog/' : '$blogSiteUrl/en/blog/';

/// The price list is a section of the sister site's home page.
String pricingUrl(String lang) =>
    _vi(lang) ? '$blogSiteUrl/#pricing' : '$blogSiteUrl/en/#pricing';

const _blogLabel ={'en': 'Blog', 'vi': 'Blog', 'ko': '블로그', 'ja': 'ブログ'};

String blogLabel(String lang) => _blogLabel[lang] ?? _blogLabel['en']!;

typedef BlogText = ({String title, String subtitle, String cta});

const _blogSection = <String, BlogText>{
  'en': (
    title: 'From our blog',
    subtitle: 'Plain-language guides to AI and technology for small business '
        'owners, written by our team.',
    cta: 'Read all articles on the Cross Tech Edu blog',
  ),
  'vi': (
    title: 'Bài viết từ blog',
    subtitle: 'Hướng dẫn dễ hiểu về AI và công nghệ cho chủ doanh nghiệp nhỏ, '
        'do đội ngũ Cross Tech Edu biên soạn.',
    cta: 'Đọc tất cả bài viết trên blog Cross Tech Edu',
  ),
  'ko': (
    title: '블로그',
    subtitle: '소규모 사업자를 위한 AI 및 기술 가이드 (영어).',
    cta: 'Cross Tech Edu 블로그의 모든 글 보기',
  ),
  'ja': (
    title: 'ブログ',
    subtitle: '中小企業の経営者向けのAI・テクノロジーガイド（英語）。',
    cta: 'Cross Tech Edu ブログの記事をすべて読む',
  ),
};

BlogText blogSection(String lang) => _blogSection[lang] ?? _blogSection['en']!;

typedef BlogArticle = ({
  String viTitle,
  String viSlug,
  String enTitle,
  String enSlug,
  String cover,
});

/// Evergreen guides shown on the About page. Covers are served by
/// crosstechedu.com.
const featuredArticles = <BlogArticle>[
  (
    viTitle: 'Cách sử dụng Google Gemini cho doanh nghiệp nhỏ từ A–Z',
    viSlug: 'cach-su-dung-google-gemini-cho-doanh-nghiep-nho',
    enTitle: 'Google Gemini guide for small business owners',
    enSlug: 'guide-to-using-google-gemini-for-smes',
    cover: '$blogSiteUrl/static/img/articles/gemini.jpeg',
  ),
  (
    viTitle: 'Hướng dẫn dùng NotebookLM cho chủ doanh nghiệp nhỏ',
    viSlug: 'huong-dan-dung-notebooklm-cho-doanh-nghiep-nho',
    enTitle: 'NotebookLM guide for small business owners',
    enSlug: 'notebooklm-guide-for-small-business',
    cover: '$blogSiteUrl/static/img/articles/gemini-notebook.jpg',
  ),
  (
    viTitle: 'Hướng dẫn dùng Canva cho người không biết thiết kế',
    viSlug: 'huong-dan-dung-canva-cho-nguoi-khong-biet-thiet-ke',
    enTitle: 'Canva guide for small business owners',
    enSlug: 'canva-guide-for-small-business-owners',
    cover: '$blogSiteUrl/static/img/articles/canva.jpg',
  ),
];

String articleTitle(BlogArticle a, String lang) =>
    _vi(lang) ? a.viTitle : a.enTitle;

String articleUrl(BlogArticle a, String lang) =>
    '${blogUrl(lang)}${_vi(lang) ? a.viSlug : a.enSlug}/';
