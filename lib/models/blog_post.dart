/// One blog article, read at build time from `content/blog/<lang>/<slug>.json`.
///
/// The JSON shape matches the articles on www.crosstechedu.com
/// (cross-web-com `content/<lang>/articles/*.json`), plus an optional
/// `draft` flag, so the writer agent can produce posts for both sites the
/// same way. See content/blog/README.md.
class BlogPost {
  const BlogPost({
    required this.lang,
    required this.slug,
    required this.translationKey,
    required this.title,
    required this.description,
    required this.published,
    required this.updated,
    required this.author,
    required this.cover,
    required this.coverAlt,
    required this.body,
    required this.draft,
  });

  /// Site language code (`en`, `vi`, `ja` or `ko`), from the folder name.
  final String lang;

  /// URL slug; must match the file name.
  final String slug;

  /// Shared by the translations of one article, so they link to each other
  /// with hreflang. Defaults to the slug.
  final String translationKey;
  final String title;

  /// Meta description, 70 to 160 characters.
  final String description;

  /// `YYYY-MM-DD`.
  final String published;
  final String updated;
  final String author;

  /// Site-absolute image path such as `/images/blog/kigo.jpg`, or empty.
  final String cover;
  final String coverAlt;

  /// Markdown.
  final String body;

  /// Drafts are skipped by the build.
  final bool draft;

  /// English path of the blog index.
  static const indexPath = '/blog';

  /// Path of this article, e.g. `/blog/my-post` or `/ja/blog/my-post`.
  String get path =>
      lang == 'en' ? '$indexPath/$slug' : '/$lang$indexPath/$slug';

  static final _slugPattern = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');
  static final _datePattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  /// Parses one article file. Throws [FormatException] naming [source] when
  /// a required field is missing or malformed, so a bad post fails the build
  /// instead of shipping a broken page.
  factory BlogPost.fromJson(
    Map<String, dynamic> json, {
    required String lang,
    required String fileSlug,
    required String source,
  }) {
    String req(String key) {
      final value = json[key];
      if (value is! String || value.trim().isEmpty) {
        throw FormatException('$source: "$key" is missing or empty');
      }
      return value.trim();
    }

    String opt(String key) {
      final value = json[key];
      return value is String ? value.trim() : '';
    }

    final slug = req('slug');
    if (slug != fileSlug) {
      throw FormatException(
          '$source: slug "$slug" does not match the file name "$fileSlug"');
    }
    if (!_slugPattern.hasMatch(slug)) {
      throw FormatException(
          '$source: slug must be lowercase letters, digits and hyphens');
    }
    final published = req('published');
    final updated = opt('updated').isEmpty ? published : opt('updated');
    for (final date in [published, updated]) {
      if (!_datePattern.hasMatch(date) || DateTime.tryParse(date) == null) {
        throw FormatException('$source: dates must be YYYY-MM-DD, got "$date"');
      }
    }
    final cover = opt('cover');
    if (cover.isNotEmpty && !cover.startsWith('/')) {
      throw FormatException(
          '$source: "cover" must be a site path starting with "/"');
    }

    return BlogPost(
      lang: lang,
      slug: slug,
      translationKey:
          opt('translation_key').isEmpty ? slug : opt('translation_key'),
      title: req('title'),
      description: req('description'),
      published: published,
      updated: updated,
      author: opt('author').isEmpty ? 'Cross Tech Edu' : opt('author'),
      cover: cover,
      coverAlt: opt('cover_alt'),
      body: req('body'),
      draft: json['draft'] == true,
    );
  }
}
