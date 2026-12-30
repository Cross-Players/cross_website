import 'dart:convert';
import 'dart:io';

import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/models/blog_post.dart';

/// Server-only (uses dart:io): reads every published article under
/// `content/blog/<lang>/*.json` at build time, newest first. Drafts are
/// skipped. Throws on a malformed file so `jaspr build` fails loudly.
List<BlogPost> loadBlogPosts({String root = 'content/blog'}) {
  final posts = <BlogPost>[];
  for (final lang in siteLangs) {
    final dir = Directory('$root/$lang');
    if (!dir.existsSync()) continue;
    final files = dir
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.json'))
        .toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    for (final file in files) {
      final name = file.uri.pathSegments.last;
      final json = jsonDecode(file.readAsStringSync());
      if (json is! Map<String, dynamic>) {
        throw FormatException('${file.path}: expected a JSON object');
      }
      final post = BlogPost.fromJson(
        json,
        lang: lang,
        fileSlug: name.substring(0, name.length - '.json'.length),
        source: file.path,
      );
      if (!post.draft) posts.add(post);
    }
  }
  posts.sort((a, b) => b.published.compareTo(a.published));
  return posts;
}

/// Server-only: reads `content/blog/topics.json` (topic name -> translation
/// keys), used to pick related articles. A missing file means no topics.
Map<String, List<String>> loadBlogTopics({String path = 'content/blog/topics.json'}) {
  final file = File(path);
  if (!file.existsSync()) return const {};
  final json = jsonDecode(file.readAsStringSync());
  if (json is! Map<String, dynamic>) {
    throw FormatException('$path: expected a JSON object');
  }
  return {
    for (final e in json.entries)
      e.key: [
        for (final k in (e.value as List)) k as String,
      ],
  };
}
