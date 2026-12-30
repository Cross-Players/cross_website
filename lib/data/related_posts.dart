import 'package:cross_website/models/blog_post.dart';

/// Articles to link at the end of [post], ported from crosstechedu.com
/// (cross-web-com `ContentRepository.related_articles`).
///
/// [topics] maps a topic name to translation keys, from
/// `content/blog/topics.json`. Only articles in the same language count. The
/// article's own topic is walked as a ring, starting after the article, so
/// every article is also linked *from* its neighbours and none is left
/// without links. A small topic is topped up from the topics that follow;
/// articles not listed in any topic come last. Articles already linked in the
/// body are skipped.
List<BlogPost> relatedPosts(
  BlogPost post,
  List<BlogPost> all,
  Map<String, List<String>> topics, {
  int limit = 3,
}) {
  final byKey = {
    for (final p in all.where((p) => p.lang == post.lang)) p.translationKey: p,
  };
  final groups = <List<BlogPost>>[
    for (final keys in topics.values)
      [
        for (final k in keys)
          if (byKey.remove(k) case final p?) p,
      ],
    byKey.values.toList(),
  ].where((g) => g.isNotEmpty).toList();

  final at = groups.indexWhere((g) => g.any((p) => p.slug == post.slug));
  if (at < 0) return const [];
  final own = groups[at];
  final pos = own.indexWhere((p) => p.slug == post.slug);
  final ordered = [
    ...own.sublist(pos + 1),
    ...own.sublist(0, pos),
    for (final g in [...groups.sublist(at + 1), ...groups.sublist(0, at)]) ...g,
  ];
  return ordered.where((p) => !post.body.contains(p.path)).take(limit).toList();
}
