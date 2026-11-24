import 'package:cross_website/components/cookie_consent_banner.dart';
import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/constants/blog_links.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/language/language_manager.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

/// The home page. Styles live in web/styles/site.css (`.x-*` classes).
class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    final lang = context.watch(LanguageManager.selectedLanguageProvider);
    String t(L text) => tx(text, lang);

    // A single root, not a fragment: the router already wraps pages in a
    // fragment, and jaspr fails to detach a fragment nested in an attached
    // fragment, which breaks navigating away from this page.
    return div(classes: 'x-page', [
      const PageSeo(SeoPages.home),
      const CookieConsentBanner(),
      const SiteHeader(),
      main_(id: 'main', [
        _hero(t),
        _clients(t),
        _cross(t),
        _services(t),
        _work(t),
        _learn(t),
        _guides(t, lang),
        _process(t),
        _pricing(t),
        _faq(t),
        _contact(t),
      ]),
      const SiteFooter(),
    ]);
  }

  Component _hero(String Function(L) t) {
    return section(classes: 'x-hero', attributes: {'aria-labelledby': 'hero-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-hero-grid', [
          div(classes: 'x-hero-copy', [
            p(classes: 'x-kicker', [Component.text(t(HeroText.kicker))]),
            h1(id: 'hero-title', [Component.text(t(HeroText.title))]),
            p(classes: 'x-lead', [Component.text(t(HeroText.lead))]),
            div(classes: 'x-ctas', [
              a(classes: 'x-btn x-btn-primary', href: '#contact', [Component.text(t(HeroText.primary))]),
              a(classes: 'x-btn x-btn-ghost', href: '#work', [Component.text(t(HeroText.secondary))]),
            ]),
          ]),
          div(classes: 'x-mark', attributes: {'aria-hidden': 'true'}, [
            RawText(_crossMark),
            div(classes: 'x-tag x-tag-tech', [
              strong([Component.text(t(HeroText.techLabel))]),
              span([Component.text(t(HeroText.techBody))]),
            ]),
            div(classes: 'x-tag x-tag-edu', [
              strong([Component.text(t(HeroText.eduLabel))]),
              span([Component.text(t(HeroText.eduBody))]),
            ]),
          ]),
        ]),
        div(classes: 'x-facts', [
          for (final fact in heroFacts)
            div(classes: 'x-fact', [
              strong([Component.text(fact.value)]),
              span([Component.text(t(fact.label))]),
            ]),
        ]),
      ]),
    ]);
  }

  Component _clients(String Function(L) t) {
    return div(classes: 'x-clients', [
      div(classes: 'x-wrap x-clients-row', [
        p([Component.text(t(ClientsText.title))]),
        ul(classes: 'x-logos', [
          for (final c in clientLogos)
            li([
              a(href: c.url, target: Target.blank, attributes: {
                'rel': 'noopener',
                'aria-label': c.name,
              }, [
                img(
                  src: c.logo,
                  alt: '${c.name} logo',
                  width: c.width,
                  height: c.height,
                  loading: MediaLoading.lazy,
                ),
              ]),
            ]),
        ]),
      ]),
    ]);
  }

  Component _cross(String Function(L) t) {
    return section(classes: 'x-sec', attributes: {'aria-labelledby': 'cross-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-head', [
          h2(id: 'cross-title', [Component.text(t(CrossText.title))]),
          p([Component.text(t(CrossText.intro))]),
        ]),
        div(classes: 'x-split', [
          div(classes: 'x-half x-half-tech', [
            h3([Component.text(t(CrossText.techTitle))]),
            ul([for (final item in CrossText.techItems) li([Component.text(t(item))])]),
          ]),
          div(classes: 'x-half x-half-edu', [
            h3([Component.text(t(CrossText.eduTitle))]),
            ul([for (final item in CrossText.eduItems) li([Component.text(t(item))])]),
          ]),
        ]),
      ]),
    ]);
  }

  Component _services(String Function(L) t) {
    return section(id: 'services', classes: 'x-sec', attributes: {'aria-labelledby': 'services-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-head', [
          h2(id: 'services-title', [Component.text(t(ServicesText.title))]),
          p([Component.text(t(ServicesText.intro))]),
        ]),
        ul(classes: 'x-services', [
          for (final s in services)
            li(classes: 'x-service', [
              h3([Component.text(t(s.title))]),
              p([Component.text(t(s.body))]),
              span(classes: 'x-stack', [Component.text(s.stack)]),
            ]),
        ]),
      ]),
    ]);
  }

  Component _work(String Function(L) t) {
    return section(id: 'work', classes: 'x-sec', attributes: {'aria-labelledby': 'work-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-head', [
          h2(id: 'work-title', [Component.text(t(WorkText.title))]),
          p([Component.text(t(WorkText.intro))]),
        ]),
        ul(classes: 'x-work', [
          for (final w in workItems)
            li([
              a(classes: 'x-work-card', href: w.url, target: Target.blank, attributes: {
                'rel': 'noopener',
                'aria-label': '${t(WorkText.open)} ${w.name} ${t(WorkText.newTab)}',
              }, [
                img(
                  src: w.cover,
                  alt: '${w.name} app screens',
                  width: 960,
                  height: 480,
                  loading: MediaLoading.lazy,
                ),
                div(classes: 'x-work-body', [
                  div(classes: 'x-work-meta', [
                    b([Component.text(w.client)]),
                    span([Component.text(t(w.market))]),
                  ]),
                  h3([Component.text(w.name)]),
                  p([Component.text(t(w.body))]),
                ]),
              ]),
            ]),
        ]),
      ]),
    ]);
  }

  Component _learn(String Function(L) t) {
    return section(id: 'learn', classes: 'x-sec x-learn', attributes: {'aria-labelledby': 'learn-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-head', [
          h2(id: 'learn-title', [Component.text(t(LearnText.title))]),
          p([Component.text(t(LearnText.intro))]),
        ]),
        ul(classes: 'x-products', [
          for (final p0 in ownProducts)
            li([
              a(classes: 'x-product', href: p0.url, [
                img(
                  src: p0.cover,
                  alt: '${p0.name}: ${t(p0.tagline)}',
                  width: 1200,
                  height: 630,
                  loading: MediaLoading.lazy,
                ),
                div(classes: 'x-product-top', [
                  h3([Component.text(p0.name)]),
                  span(classes: 'x-status', [Component.text(t(p0.status))]),
                ]),
                p(classes: 'x-tagline', [Component.text(t(p0.tagline))]),
                p([Component.text(t(p0.body))]),
              ]),
            ]),
        ]),
      ]),
    ]);
  }

  Component _guides(String Function(L) t, String lang) {
    return section(id: 'guides', classes: 'x-sec', attributes: {'aria-labelledby': 'guides-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-head', [
          h2(id: 'guides-title', [Component.text(t(GuidesText.title))]),
          p([Component.text(t(GuidesText.intro))]),
        ]),
        ul(classes: 'x-guides', [
          for (final article in featuredArticles)
            li([
              a(classes: 'x-guide', href: articleUrl(article, lang), [
                img(
                  src: article.cover,
                  alt: '',
                  width: 1200,
                  height: 675,
                  loading: MediaLoading.lazy,
                ),
                h3([Component.text(articleTitle(article, lang))]),
              ]),
            ]),
        ]),
        a(classes: 'x-btn x-btn-ghost', href: blogUrl(lang), [Component.text(t(GuidesText.all))]),
      ]),
    ]);
  }

  Component _process(String Function(L) t) {
    return section(id: 'process', classes: 'x-sec', attributes: {'aria-labelledby': 'process-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-head', [
          h2(id: 'process-title', [Component.text(t(ProcessText.title))]),
        ]),
        ol(classes: 'x-steps', [
          for (final s in processSteps)
            li(classes: 'x-step', [
              h3([Component.text(t(s.title))]),
              p([Component.text(t(s.body))]),
              span(classes: 'x-dur', [Component.text(t(s.duration))]),
            ]),
        ]),
      ]),
    ]);
  }

  Component _pricing(String Function(L) t) {
    return section(id: 'pricing', classes: 'x-sec', attributes: {'aria-labelledby': 'pricing-title'}, [
      div(classes: 'x-wrap', [
        div(classes: 'x-price', [
          div([
            h2(id: 'pricing-title', [Component.text(t(PricingText.title))]),
            p([Component.text(t(PricingText.body))]),
          ]),
          div(classes: 'x-price-side', [
            div(classes: 'x-amount', [
              Component.text(t((en: '\$300', vi: '6 triệu đ'))),
              small([Component.text(t((en: 'starting price per developer, per month', vi: 'giá khởi điểm mỗi lập trình viên, mỗi tháng')))]),
            ]),
            a(
              classes: 'x-btn x-btn-primary',
              href: t(PricingText.url),
              [Component.text(t(PricingText.cta))],
            ),
          ]),
        ]),
      ]),
    ]);
  }

  Component _faq(String Function(L) t) {
    return section(id: 'faq', classes: 'x-sec', attributes: {'aria-labelledby': 'faq-title'}, [
      div(classes: 'x-wrap x-faq-grid', [
        div(classes: 'x-head', [
          h2(id: 'faq-title', [Component.text(t(FaqText.title))]),
        ]),
        div(classes: 'x-faq', [
          for (final f in faqs)
            details([
              summary([Component.text(t(f.q))]),
              p([Component.text(t(f.a))]),
            ]),
        ]),
      ]),
    ]);
  }

  Component _contact(String Function(L) t) {
    return section(id: 'contact', classes: 'x-sec x-contact', attributes: {'aria-labelledby': 'contact-title'}, [
      div(classes: 'x-wrap x-contact-grid', [
        div([
          h2(id: 'contact-title', [Component.text(t(ContactText.title))]),
          p([Component.text(t(ContactText.body))]),
          p(classes: 'x-hours', [Component.text(t(ContactText.hours))]),
        ]),
        ul(classes: 'x-channels', [
          li([
            a(classes: 'x-channel', href: 'mailto:${Contact.email}', [
              div([span([Component.text(t(ContactText.email))]), strong([Component.text(Contact.email)])]),
            ]),
          ]),
          li([
            a(classes: 'x-channel', href: 'tel:${Contact.phoneE164}', [
              div([span([Component.text(t(ContactText.call))]), strong([Component.text(Contact.phoneDisplay)])]),
            ]),
          ]),
          li([
            a(classes: 'x-channel', href: Contact.zalo, target: Target.blank, attributes: {'rel': 'noopener'}, [
              div([span([Component.text('Zalo')]), strong([Component.text(t(ContactText.zalo))])]),
              img(src: '/images/zalo-qr.png', alt: t(ContactText.qrAlt), width: 72, height: 72, loading: MediaLoading.lazy),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}

/// The brand mark: a cobalt "technology" stroke crossing a highlighter
/// "education" stroke. `pathLength="1"` lets the CSS draw both in once.
const _crossMark = '''
<svg viewBox="0 0 400 400" role="presentation" focusable="false">
  <g fill="none" stroke-linecap="round">
    <circle cx="200" cy="200" r="168" stroke="currentColor" stroke-opacity=".12" stroke-width="1.5" stroke-dasharray="4 8"/>
    <path class="x-stroke-edu x-draw x-late" pathLength="1" d="M318 82 L82 318" stroke-width="64"/>
    <path class="x-stroke-tech x-draw" pathLength="1" d="M82 82 L318 318" stroke-width="64"/>
  </g>
  <g class="x-pop" stroke-width="3">
    <circle class="x-node" cx="82" cy="82" r="13"/>
    <circle class="x-node" cx="318" cy="318" r="13"/>
    <circle class="x-node" cx="318" cy="82" r="13"/>
    <circle class="x-node" cx="82" cy="318" r="13"/>
  </g>
</svg>
''';
