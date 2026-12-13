import 'package:cross_website/components/seo.dart';
import 'package:cross_website/components/site/site_cookie_banner.dart';
import 'package:cross_website/components/site/site_footer.dart';
import 'package:cross_website/components/site/site_header.dart';
import 'package:cross_website/content/site_content.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Privacy notice for this website (the cookie banner links here). App
/// privacy policies live with each app, e.g. /gplx/policy.
class Privacy extends StatelessComponent {
  const Privacy({required this.lang, super.key});

  /// Site language code, from the route.
  final String lang;

  static const L _title = (
    en: 'Website privacy notice',
    vi: 'Thông báo quyền riêng tư của website',
    ja: 'Webサイトのプライバシーについて',
    ko: '웹사이트 개인정보 안내',
  );
  static const L _updated = (
    en: 'Last updated 13 December 2026',
    vi: 'Cập nhật ngày 13/12/2026',
    ja: '最終更新日：2026年12月13日',
    ko: '최종 수정일: 2026년 12월 13일',
  );
  static const L _questions =
      (en: 'Questions', vi: 'Câu hỏi', ja: 'お問い合わせ', ko: '문의');
  static const _sections = <({L heading, L body})>[
    (
      heading: (
        en: 'What this website stores',
        vi: 'Website lưu những gì',
        ja: 'このサイトが保存するもの',
        ko: '이 사이트가 저장하는 것'
      ),
      body: (
        en: 'This site uses two cookies, only in your browser: cookie_consent '
            'remembers whether you accepted cookies, and active-theme remembers '
            'light or dark mode. Each lasts one year. The language is part of '
            'the address (/vi, /ja, /ko), so it needs no cookie.',
        vi: 'Website dùng hai cookie, chỉ trong trình duyệt của bạn: '
            'cookie_consent ghi nhớ bạn đã đồng ý cookie hay chưa, và '
            'active-theme ghi nhớ chế độ sáng hoặc tối. Mỗi cookie lưu một năm. '
            'Ngôn ngữ nằm trong địa chỉ (/vi, /ja, /ko) nên không cần cookie.',
        ja: 'このサイトはブラウザ内だけに2つのCookieを保存します。cookie_consentは'
            'Cookieへの同意の有無を、active-themeはライト／ダークモードの設定を記憶'
            'します。保存期間はそれぞれ1年です。言語はURL（/vi、/ja、/ko）で切り替わる'
            'ため、Cookieは使いません。',
        ko: '이 사이트는 브라우저에만 쿠키 두 개를 저장합니다. cookie_consent는 쿠키 '
            '동의 여부를, active-theme는 라이트/다크 모드를 기억합니다. 각각 1년간 '
            '유지됩니다. 언어는 주소(/vi, /ja, /ko)로 구분되므로 쿠키가 필요 없습니다.',
      ),
    ),
    (
      heading: (
        en: 'What we do not do',
        vi: 'Những gì chúng tôi không làm',
        ja: '行わないこと',
        ko: '하지 않는 것'
      ),
      body: (
        en: 'We do not run advertising trackers on this site, and we do not '
            'collect personal data through it. We count visits with Vercel Web '
            'Analytics, which uses no cookies and does not identify you; it '
            'records which page was viewed, the referring site, and your '
            'country, browser and device type. Fonts are loaded from '
            'Google Fonts, which receives your IP address to serve them.',
        vi: 'Chúng tôi không chạy công cụ theo dõi quảng cáo trên website này, '
            'và không thu thập dữ liệu cá nhân qua website. Chúng tôi đếm lượt '
            'truy cập bằng Vercel Web Analytics, công cụ này không dùng cookie '
            'và không nhận diện bạn; nó chỉ ghi lại trang được xem, trang giới '
            'thiệu, quốc gia, trình duyệt và loại thiết bị. Phông '
            'chữ được tải từ Google Fonts, dịch vụ này nhận địa chỉ IP của bạn để '
            'gửi phông chữ.',
        ja: 'このサイトでは広告トラッキングを行わず、サイトを通じて個人データを収集'
            'しません。訪問数はVercel Web Analyticsで計測しています。Cookieは使用'
            'せず、個人を特定しません。記録するのは閲覧ページ、参照元サイト、国、'
            'ブラウザ、端末の種類のみです。フォントはGoogle Fontsから読み込まれ、その際に'
            'お使いのIPアドレスがGoogleに送信されます。',
        ko: '이 사이트는 광고 추적기를 사용하지 않으며, 사이트를 통해 개인 정보를 '
            '수집하지 않습니다. 방문 수는 Vercel Web Analytics로 집계하며, 쿠키를 '
            '사용하지 않고 개인을 식별하지 않습니다. 조회한 페이지, 유입 사이트, '
            '국가, 브라우저, 기기 유형만 기록합니다. 글꼴은 Google Fonts에서 불러오며, 이때 IP '
            '주소가 Google에 전달됩니다.',
      ),
    ),
    (
      heading: (
        en: 'When you contact us',
        vi: 'Khi bạn liên hệ',
        ja: 'お問い合わせいただいた場合',
        ko: '문의하실 때'
      ),
      body: (
        en: 'If you email, call or message us on Zalo, we use what you send only '
            'to reply and prepare a quote. Ask us at any time to delete it.',
        vi: 'Nếu bạn gửi email, gọi điện hoặc nhắn Zalo, chúng tôi chỉ dùng thông '
            'tin đó để trả lời và lập báo giá. Bạn có thể yêu cầu xóa bất cứ lúc nào.',
        ja: 'メール、電話、Zaloでご連絡いただいた内容は、返信と見積もり作成にのみ'
            '使用します。いつでも削除をご依頼いただけます。',
        ko: '이메일, 전화, Zalo로 보내 주신 내용은 회신과 견적 작성에만 사용합니다. '
            '언제든 삭제를 요청하실 수 있습니다.',
      ),
    ),
    (
      heading: (
        en: 'Our apps',
        vi: 'Ứng dụng của chúng tôi',
        ja: '自社アプリ',
        ko: '자체 앱'
      ),
      body: (
        en: 'Each app has its own privacy policy, linked from its store listing.',
        vi: 'Mỗi ứng dụng có chính sách bảo mật riêng, được liên kết từ trang của ứng dụng trên store.',
        ja: '各アプリには個別のプライバシーポリシーがあり、ストアの掲載ページからご覧いただけます。',
        ko: '각 앱에는 별도의 개인정보 처리방침이 있으며, 스토어 페이지에서 확인할 수 있습니다.',
      ),
    ),
  ];

  @override
  Component build(BuildContext context) {
    String t(L text) => tx(text, lang);

    return div(classes: 'x-page', [
      PageSeo(seoPage('/privacy', lang), enPath: '/privacy'),
      SiteHeader(lang: lang, path: '/privacy'),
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
              Component.text('${t(_questions)}: '),
              a(
                  href: 'mailto:${Contact.email}',
                  [Component.text(Contact.email)]),
            ]),
          ]),
        ]),
      ]),
      SiteFooter(lang: lang),
      SiteCookieBanner(lang: lang),
    ]);
  }
}
