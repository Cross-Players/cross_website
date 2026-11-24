import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/constants/blog_links.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/language/language_manager.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

/// The About page. Styles live in web/styles/site.css (`.x-*` classes).
class AboutNew extends StatelessComponent {
  const AboutNew({super.key});

  @override
  Component build(BuildContext context) {
    final lang = context.watch(LanguageManager.selectedLanguageProvider);
    String t(L text) => tx(text, lang);

    return div(classes: 'x-page', [
      const PageSeo(SeoPages.about),
      const SiteHeader(),
      main_(id: 'main', [
        section(classes: 'x-about-hero', attributes: {'aria-labelledby': 'about-title'}, [
          div(classes: 'x-wrap x-about-hero-grid', [
            div([
              p(classes: 'x-kicker', [Component.text(t(AboutText.kicker))]),
              h1(id: 'about-title', [Component.text(t(AboutText.title))]),
              p(classes: 'x-lead', [Component.text(t(AboutText.lead))]),
            ]),
            figure(classes: 'x-about-photo', [
              img(
                src: '/images/team-hanoi.webp',
                alt: 'The Cross Tech Edu team in Hanoi',
                width: 1200,
                height: 900,
              ),
            ]),
          ]),
        ]),
        section(classes: 'x-sec', attributes: {'aria-labelledby': 'story-title'}, [
          div(classes: 'x-wrap x-story', [
            h2(id: 'story-title', [Component.text(t(AboutText.storyTitle))]),
            div(classes: 'x-story-body', [
              for (final paragraph in AboutText.story) p([Component.text(t(paragraph))]),
            ]),
          ]),
        ]),
        section(classes: 'x-sec', attributes: {'aria-labelledby': 'values-title'}, [
          div(classes: 'x-wrap', [
            div(classes: 'x-head', [
              h2(id: 'values-title', [Component.text(t(AboutText.valuesTitle))]),
            ]),
            div(classes: 'x-values', [
              _value(t(AboutText.vision), t(AboutText.visionBody)),
              _value(t(AboutText.mission), t(AboutText.missionBody)),
              _value(t(AboutText.philosophy), t(AboutText.philosophyBody), quote: true),
            ]),
          ]),
        ]),
        section(id: 'team', classes: 'x-sec', attributes: {'aria-labelledby': 'team-title'}, [
          div(classes: 'x-wrap', [
            div(classes: 'x-head', [
              h2(id: 'team-title', [Component.text(t(AboutText.teamTitle))]),
            ]),
            ul(classes: 'x-team', [
              for (final m in team)
                li(classes: 'x-member', [
                  img(src: m.photo, alt: m.name, width: 88, height: 88, loading: MediaLoading.lazy),
                  div([
                    h3([
                      if (m.site != null)
                        a(href: m.site!, attributes: {'rel': 'noopener'}, [Component.text(m.name)])
                      else
                        Component.text(m.name),
                    ]),
                    p(classes: 'x-role', [Component.text(t(m.role))]),
                    p([Component.text(t(m.bio))]),
                  ]),
                ]),
            ]),
          ]),
        ]),
        section(classes: 'x-sec', attributes: {'aria-labelledby': 'promise-title'}, [
          div(classes: 'x-wrap', [
            div(classes: 'x-head', [
              h2(id: 'promise-title', [Component.text(t(AboutText.promiseTitle))]),
            ]),
            ul(classes: 'x-promises', [
              for (final item in AboutText.promises) li([Component.text(t(item))]),
            ]),
          ]),
        ]),
        section(classes: 'x-sec', attributes: {'aria-labelledby': 'guides-title'}, [
          div(classes: 'x-wrap', [
            div(classes: 'x-head', [
              h2(id: 'guides-title', [Component.text(t(GuidesText.title))]),
              p([Component.text(t(GuidesText.intro))]),
            ]),
            ul(classes: 'x-guides', [
              for (final article in featuredArticles)
                li([
                  a(classes: 'x-guide', href: articleUrl(article, lang), [
                    img(src: article.cover, alt: '', width: 1200, height: 675, loading: MediaLoading.lazy),
                    h3([Component.text(articleTitle(article, lang))]),
                  ]),
                ]),
            ]),
          ]),
        ]),
        section(id: 'contact', classes: 'x-sec x-contact', attributes: {'aria-labelledby': 'contact-title'}, [
          div(classes: 'x-wrap x-contact-grid', [
            div([
              h2(id: 'contact-title', [Component.text(t(ContactText.title))]),
              p([Component.text(t(ContactText.body))]),
            ]),
            ul(classes: 'x-channels', [
              li([
                a(classes: 'x-channel', href: 'mailto:${Contact.email}', [
                  div([span([Component.text(t(ContactText.email))]), strong([Component.text(Contact.email)])]),
                ]),
              ]),
              li([
                a(classes: 'x-channel', href: tx(PricingText.url, lang), [
                  div([span([Component.text(t(FooterText.pricing))]), strong([Component.text(t(PricingText.cta))])]),
                ]),
              ]),
            ]),
          ]),
        ]),
      ]),
      const SiteFooter(),
    ]);
  }

  Component _value(String title, String body, {bool quote = false}) {
    return div(classes: 'x-value', [
      h3([Component.text(title)]),
      p(classes: quote ? 'x-value-quote' : null, [Component.text(body)]),
    ]);
  }
}
