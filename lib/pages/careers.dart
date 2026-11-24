import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/site_cookie_banner.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Job listings, read from Firestore at build time (see main.server.dart).
/// Hidden from the navigation and noindex for now; English only.
class Careers extends StatelessComponent {
  const Careers({this.jobs = const [], this.errorMessage, super.key});

  final List<Map<String, String>> jobs;
  final String? errorMessage;

  static const lang = 'en';

  @override
  Component build(BuildContext context) {
    String t(L text) => tx(text, lang);

    return div(classes: 'x-page', [
      const PageSeo(SeoPages.careers),
      const SiteHeader(lang: lang, path: '/'),
      main_(id: 'main', [
        section(classes: 'x-about-hero', [
          div(classes: 'x-wrap', [
            h1([Component.text(t(CareersText.title))]),
            p(classes: 'x-lead', [Component.text(t(CareersText.lead))]),
          ]),
        ]),
        section(classes: 'x-sec', [
          div(classes: 'x-wrap', [
            if (errorMessage != null || jobs.isEmpty)
              p(classes: 'x-lead', [Component.text(t(CareersText.empty))])
            else
              table(classes: 'x-jobs', [
                thead([
                  tr([
                    th([Component.text(t(CareersText.job))]),
                    th([Component.text(t(CareersText.salary))]),
                    th([Component.text(t(CareersText.deadline))]),
                  ]),
                ]),
                tbody([
                  for (final job in jobs)
                    tr([
                      td([
                        if ((job['link'] ?? '').isNotEmpty)
                          a(href: job['link']!, target: Target.blank, attributes: {'rel': 'noopener'}, [Component.text(job['title'] ?? '')])
                        else
                          Component.text(job['title'] ?? ''),
                      ]),
                      td([Component.text('${job['salary'] ?? ''} ${t(CareersText.salaryUnit)}')]),
                      td([Component.text(job['deadlineTime'] ?? '')]),
                    ]),
                ]),
              ]),
            div(classes: 'x-legal-body x-apply', [
              h2([Component.text(t(CareersText.applyTitle))]),
              p([
                Component.text('${t(CareersText.applyBody)} '),
                a(href: 'mailto:$careersEmail', [Component.text(careersEmail)]),
              ]),
            ]),
          ]),
        ]),
      ]),
      const SiteFooter(lang: lang),
      const SiteCookieBanner(lang: lang),
    ]);
  }
}
