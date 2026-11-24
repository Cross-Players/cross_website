import 'package:cross_website/language/language_manager.dart';
import 'package:cross_website/pages/career_view.dart';
import 'package:cross_website/pages/policy/gplx_policy.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

/// Pages from before the redesign (careers, GPLX policy). They depend on the
/// Riverpod language providers and the translations CSV, so each one hydrates
/// as its own client island with its own [ProviderScope]. The redesigned
/// pages do not load this code.
@client
class LegacyPage extends StatelessComponent {
  const LegacyPage({
    required this.page,
    this.jobs = const [],
    this.errorMessage,
    super.key,
  });

  /// `careers` or `gplx-policy`.
  final String page;
  final List<Map<String, String>> jobs;
  final String? errorMessage;

  @override
  Component build(BuildContext context) {
    LanguageManager.ensureLoaded();
    return ProviderScope(
      child: switch (page) {
        'careers' => CareerView(jobs: jobs, errorMessage: errorMessage),
        _ => const GPLXPolicy(),
      },
    );
  }
}
