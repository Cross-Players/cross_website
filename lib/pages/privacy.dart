import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:cross_website/language/language_manager.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_riverpod/jaspr_riverpod.dart';

/// Privacy notice for this website (the cookie banner links here). App
/// privacy policies live with each app, e.g. /gplx/policy.
class Privacy extends StatelessComponent {
  const Privacy({super.key});

  static const L _title = (en: 'Website privacy notice', vi: 'Thông báo quyền riêng tư của website');
  static const L _updated = (en: 'Last updated 25 November 2026', vi: 'Cập nhật ngày 25/11/2026');
  static const _sections = <({L heading, L body})>[
    (
      heading: (en: 'What this website stores', vi: 'Website lưu những gì'),
      body: (
        en: 'This site sets three cookies, only in your browser: cookie_consent '
            'remembers whether you accepted cookies, lang remembers your '
            'language, and active-theme remembers light or dark mode. Each '
            'lasts one year. The language cookie is only set if you accept.',
        vi: 'Website đặt ba cookie, chỉ trong trình duyệt của bạn: cookie_consent '
            'ghi nhớ bạn đã đồng ý cookie hay chưa, lang ghi nhớ ngôn ngữ, và '
            'active-theme ghi nhớ chế độ sáng hoặc tối. Mỗi cookie lưu một năm. '
            'Cookie ngôn ngữ chỉ được đặt khi bạn đồng ý.',
      ),
    ),
    (
      heading: (en: 'What we do not do', vi: 'Những gì chúng tôi không làm'),
      body: (
        en: 'We do not run analytics or advertising trackers on this site, and '
            'we do not collect personal data through it. Fonts are loaded from '
            'Google Fonts, which receives your IP address to serve them.',
        vi: 'Chúng tôi không chạy công cụ phân tích hay theo dõi quảng cáo trên '
            'website này, và không thu thập dữ liệu cá nhân qua website. Phông '
            'chữ được tải từ Google Fonts, dịch vụ này nhận địa chỉ IP của bạn để '
            'gửi phông chữ.',
      ),
    ),
    (
      heading: (en: 'When you contact us', vi: 'Khi bạn liên hệ'),
      body: (
        en: 'If you email, call or message us on Zalo, we use what you send only '
            'to reply and prepare a quote. Ask us at any time to delete it.',
        vi: 'Nếu bạn gửi email, gọi điện hoặc nhắn Zalo, chúng tôi chỉ dùng thông '
            'tin đó để trả lời và lập báo giá. Bạn có thể yêu cầu xóa bất cứ lúc nào.',
      ),
    ),
    (
      heading: (en: 'Our apps', vi: 'Ứng dụng của chúng tôi'),
      body: (
        en: 'Each app has its own privacy policy, linked from its store listing.',
        vi: 'Mỗi ứng dụng có chính sách bảo mật riêng, được liên kết từ trang của ứng dụng trên store.',
      ),
    ),
  ];

  @override
  Component build(BuildContext context) {
    final lang = context.watch(LanguageManager.selectedLanguageProvider);
    String t(L text) => tx(text, lang);

    return div(classes: 'x-page', [
      const PageSeo(SeoPages.privacy),
      const SiteHeader(),
      main_(id: 'main', [
        section(classes: 'x-about-hero', [
          div(classes: 'x-wrap', [
            h1([Component.text(t(_title))]),
            p(classes: 'x-lead', [Component.text(t(_updated))]),
          ]),
        ]),
        section(classes: 'x-sec', [
          div(classes: 'x-wrap x-legal-body', [
            for (final s in _sections) ...[
              h2([Component.text(t(s.heading))]),
              p([Component.text(t(s.body))]),
            ],
            p([
              Component.text('${t((en: 'Questions', vi: 'Câu hỏi'))}: '),
              a(href: 'mailto:${Contact.email}', [Component.text(Contact.email)]),
            ]),
          ]),
        ]),
      ]),
      const SiteFooter(),
    ]);
  }
}
