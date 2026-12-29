// On-page SEO check for the built site, ported from crosstechedu.com
// (cross-web-com `app/seo_audit.py`) and trimmed to the rules that matter
// for being indexed. Run after `jaspr build`:
//
//   dart run tool/seo_check.dart
//
// It reads build/jaspr/sitemap.xml and checks every listed page. Exits with
// code 1 and a list of problems if any page fails, so a bad page is caught
// before it is pushed.
import 'dart:io';

const siteUrl = 'https://www.crosstechedu.site';

String _text(String html) => html
    .replaceAll(RegExp(r'<[^>]+>'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

String? _attr(String tag, String name) =>
    RegExp('$name="([^"]*)"').firstMatch(tag)?.group(1);

/// The first `<link>`/`<meta>` tag in [head] whose attributes contain all of
/// [has] (attribute order does not matter).
String? _tag(String head, String element, List<String> has) {
  for (final m in RegExp('<$element [^>]*>').allMatches(head)) {
    final t = m.group(0)!;
    if (has.every(t.contains)) return t;
  }
  return null;
}

List<String> check(String page, String url, {bool expectRelated = true}) {
  final problems = <String>[];
  final head = page.split('</head>').first;
  final body = page.contains('</head>') ? page.split('</head>')[1] : page;
  final lang = RegExp(r'<html lang="([a-z-]+)"').firstMatch(page)?.group(1);

  final canonical = _tag(head, 'link', ['rel="canonical"']);
  final canonicalHref = canonical == null ? null : _attr(canonical, 'href');
  if (canonicalHref != url) {
    problems.add('canonical should be $url, found ${canonicalHref ?? 'none'}');
  }
  if (lang == null) {
    problems.add('<html> has no lang');
  } else if (_tag(head, 'link', ['hreflang="$lang"', 'href="$url"']) == null) {
    problems.add('missing self-referencing hreflang="$lang"');
  }

  final robots = _tag(head, 'meta', ['name="robots"']);
  if (robots != null && (_attr(robots, 'content') ?? '').contains('noindex')) {
    problems.add('page is in the sitemap but has noindex');
  }

  final title = RegExp(r'<title>(.*?)</title>', dotAll: true).firstMatch(head);
  if (title == null || _text(title.group(1)!).isEmpty) {
    problems.add('missing <title>');
  }
  final desc = _tag(head, 'meta', ['name="description"']);
  final descText = desc == null ? '' : _attr(desc, 'content') ?? '';
  // Japanese and Korean pack more meaning per character, so allow shorter.
  final minDesc = (lang == 'ja' || lang == 'ko') ? 40 : 70;
  if (descText.length < minDesc || descText.length > 160) {
    problems.add('meta description is ${descText.length} characters '
        '(needs $minDesc-160)');
  }
  if (_tag(head, 'meta', ['property="og:image"']) == null) {
    problems.add('missing og:image');
  }

  final h1s = RegExp(r'<h1[^>]*>(.*?)</h1>', dotAll: true).allMatches(body);
  if (h1s.length != 1) {
    problems.add('page has ${h1s.length} <h1> elements (needs exactly 1)');
  }

  // Images that carry content (wide ones) need alt text; small icons and
  // card thumbnails next to a titled link may be decorative.
  for (final m in RegExp(r'<img [^>]*>').allMatches(body)) {
    final img = m.group(0)!;
    final width = int.tryParse(_attr(img, 'width') ?? '') ?? 0;
    final decorative = !img.contains('alt="');
    final inCard = img.contains('loading="lazy"');
    if (width >= 600 && decorative && !inCard) {
      problems.add('image without alt text: ${_attr(img, 'src')}');
    }
  }

  // Articles should link on to other articles, so none is a dead end.
  if (expectRelated &&
      RegExp(r'/blog/[a-z0-9-]+$').hasMatch(url) &&
      !body.contains('class="x-article-related"')) {
    problems.add('article has no related-articles links');
  }
  return problems;
}

void main(List<String> args) {
  final root = args.isEmpty ? 'build/jaspr' : args.first;
  final sitemap = File('$root/sitemap.xml');
  if (!sitemap.existsSync()) {
    stderr.writeln('$root/sitemap.xml not found: run jaspr build first.');
    exit(1);
  }
  final urls = RegExp(r'<loc>([^<]+)</loc>')
      .allMatches(sitemap.readAsStringSync())
      .map((m) => m.group(1)!)
      .toList();
  // A language with a single article has nothing to link to yet.
  String blogLang(String url) =>
      RegExp(r'^/([a-z]{2})/blog/')
          .firstMatch(url.substring(siteUrl.length))
          ?.group(1) ??
      'en';
  final articlesPerLang = <String, int>{};
  for (final url
      in urls.where((u) => RegExp(r'/blog/[a-z0-9-]+$').hasMatch(u))) {
    articlesPerLang.update(blogLang(url), (n) => n + 1, ifAbsent: () => 1);
  }
  var failed = 0;
  for (final url in urls) {
    final path = url.substring(siteUrl.length);
    final file = File('$root${path == '/' ? '' : path}/index.html');
    final problems = file.existsSync()
        ? check(file.readAsStringSync(), url,
            expectRelated: (articlesPerLang[blogLang(url)] ?? 0) > 1)
        : ['no built page at ${file.path}'];
    if (problems.isNotEmpty) {
      failed++;
      stdout.writeln(url);
      for (final p in problems) {
        stdout.writeln('  - $p');
      }
    }
  }
  stdout.writeln('${urls.length - failed}/${urls.length} pages pass.');
  if (failed > 0) exit(1);
}
