/// All copy for the site, in English, Vietnamese, Japanese and Korean.
///
/// Each language has its own pre-rendered URLs (English at the root, the
/// others under /vi, /ja and /ko), so every string here is indexed by search
/// engines. The [L] record has a field per language: a missing translation is
/// a compile error, not a blank on the page.
library;

import 'package:cross_website/constants/blog_links.dart';

/// One string in every site language.
typedef L = ({String en, String vi, String ja, String ko});

String tx(L text, String lang) => switch (lang) {
      'vi' => text.vi,
      'ja' => text.ja,
      'ko' => text.ko,
      _ => text.en,
    };

/// The site's languages, each with its own URLs: English at the root, the
/// others under /<code>.
const siteLangs = ['en', 'vi', 'ja', 'ko'];

/// Native name of each language, for the language switch.
const langNames = {
  'en': 'English',
  'vi': 'Tiếng Việt',
  'ja': '日本語',
  'ko': '한국어',
};

/// Open Graph locale of each language.
const ogLocales = {'en': 'en_US', 'vi': 'vi_VN', 'ja': 'ja_JP', 'ko': 'ko_KR'};

/// [path] (an English path such as `/`, `/about` or `/#services`) in [lang].
String localPath(String path, String lang) {
  if (lang == 'en') return path;
  if (path == '/') return '/$lang';
  if (path.startsWith('/#')) return '/$lang${path.substring(1)}';
  return '/$lang$path';
}

const sisterSite = blogSiteUrl;

abstract final class Contact {
  static const email = 'contact@crosstechedu.com';
  static const phoneDisplay = '+84 338 305 895';
  static const phoneE164 = '+84338305895';
  static const zalo = 'https://zalo.me/3402955950888745400';
  static const maps = 'https://maps.app.goo.gl/8RR39Ge1WESWiPcj6';
  static const L hoursShort = (
    en: 'Hanoi, Vietnam · working in JST, KST and CET hours',
    vi: 'Hà Nội, Việt Nam · làm việc theo giờ JST, KST và CET',
    ja: 'ベトナム・ハノイ｜JST・KST・CETの時間帯に対応',
    ko: '베트남 하노이 · KST·JST·CET 시간대 대응',
  );
  static const L address = (
    en: 'No. 24 - K7, Ciputra Urban Area, Phu Thuong Ward, Tay Ho, Hanoi, '
        'Vietnam',
    vi: 'Số 24 - K7, Khu đô thị Ciputra, Phường Phú Thượng, Tây Hồ, Hà Nội',
    ja: 'ベトナム ハノイ市タイホー区フートゥオン坊 シプトラ都市区 K7-24',
    ko: '베트남 하노이 떠이호 푸트엉 시푸트라 신도시 K7-24',
  );
}

const socialLinks = <({String name, String url})>[
  (name: 'Facebook', url: 'https://www.facebook.com/profile.php?id=61578180279419'),
  (name: 'LinkedIn', url: 'https://www.linkedin.com/company/cross-tech-edu/'),
  (name: 'X', url: 'https://x.com/CrossTechEdu'),
  (name: 'Zalo', url: Contact.zalo),
];

// ---------------------------------------------------------------------------
// Navigation
// ---------------------------------------------------------------------------

abstract final class NavText {
  static const L about = (en: 'About', vi: 'Về chúng tôi', ja: '会社概要', ko: '회사 소개');
  static const L services = (en: 'Services', vi: 'Dịch vụ', ja: 'サービス', ko: '서비스');
  static const L work = (en: 'Work', vi: 'Dự án', ja: '実績', ko: '포트폴리오');
  static const L learn = (en: 'Products', vi: 'Sản phẩm', ja: '自社製品', ko: '자체 제품');
  static const L contact = (en: 'Get a quote', vi: 'Nhận báo giá', ja: '見積もり依頼', ko: '견적 요청');
  static const L menu = (en: 'Menu', vi: 'Menu', ja: 'メニュー', ko: '메뉴');
  static const L language = (en: 'Language', vi: 'Ngôn ngữ', ja: '言語', ko: '언어');
  static const L home = (en: 'Cross Tech Edu home', vi: 'Trang chủ Cross Tech Edu', ja: 'Cross Tech Edu ホーム', ko: 'Cross Tech Edu 홈');
  static const L skip = (en: 'Skip to content', vi: 'Bỏ qua tới nội dung', ja: '本文へスキップ', ko: '본문으로 건너뛰기');
  static const L homeCrumb = (en: 'Home', vi: 'Trang chủ', ja: 'ホーム', ko: '홈');
}

// ---------------------------------------------------------------------------
// Home
// ---------------------------------------------------------------------------

abstract final class HeroText {
  static const L kicker = (
    en: 'Software company and EdTech studio in Hanoi, Vietnam',
    vi: 'Công ty phần mềm và studio EdTech tại Hà Nội',
    ja: 'ベトナム・ハノイのソフトウェア開発会社／EdTechスタジオ',
    ko: '베트남 하노이의 소프트웨어 개발사 겸 에듀테크 스튜디오',
  );
  static const L title = (
    en: 'Where technology crosses education.',
    vi: 'Nơi công nghệ giao với giáo dục.',
    ja: 'テクノロジーと教育が交わる場所。',
    ko: '기술과 교육이 만나는 곳.',
  );
  static const L lead = (
    en: 'Cross Tech Edu builds web apps, mobile apps and AI tools for '
        'businesses and schools, and teaches people to use them. One Vietnam '
        'team ships your product in two-week sprints and writes the guides '
        'that help your staff and learners get value from it.',
    vi: 'Cross Tech Edu xây dựng ứng dụng web, mobile và công cụ AI cho doanh '
        'nghiệp và trường học, đồng thời hướng dẫn mọi người sử dụng chúng. '
        'Một đội kỹ thuật tại Việt Nam bàn giao sản phẩm theo sprint 2 tuần và '
        'viết tài liệu giúp nhân viên, học viên khai thác hiệu quả.',
    ja: 'Cross Tech Eduは、企業や学校向けにWebアプリ、モバイルアプリ、AIツールを'
        '開発し、使い方まで伝えます。ベトナムのチームが2週間スプリントで開発を進め、'
        '社員や学習者が使いこなせるガイドも用意します。',
    ko: 'Cross Tech Edu는 기업과 학교를 위한 웹 앱, 모바일 앱, AI 도구를 만들고 '
        '사용법까지 알려 드립니다. 베트남 팀이 2주 스프린트로 제품을 개발하고, '
        '직원과 학습자가 제대로 활용할 수 있도록 가이드를 함께 제공합니다.',
  );
  static const L primary = (en: 'Start a project', vi: 'Bắt đầu dự án', ja: 'プロジェクトを相談する', ko: '프로젝트 상담하기');
  static const L secondary = (en: 'See our work', vi: 'Xem dự án', ja: '実績を見る', ko: '포트폴리오 보기');
  static const L techLabel = (en: 'Technology', vi: 'Công nghệ', ja: 'テクノロジー', ko: '기술');
  static const L techBody = (
    en: 'Web, mobile, backend, cloud and AI',
    vi: 'Web, mobile, backend, cloud và AI',
    ja: 'Web・モバイル・バックエンド・クラウド・AI',
    ko: '웹, 모바일, 백엔드, 클라우드, AI',
  );
  static const L eduLabel = (en: 'Education', vi: 'Giáo dục', ja: '教育', ko: '교육');
  static const L eduBody = (
    en: 'Learning apps and AI guides',
    vi: 'Ứng dụng học tập và hướng dẫn AI',
    ja: '学習アプリとAIガイド',
    ko: '학습 앱과 AI 가이드',
  );
}

typedef Fact = ({L value, L label});

const heroFacts = <Fact>[
  (
    value: (en: '2 weeks', vi: '2 tuần', ja: '2週間', ko: '2주'),
    label: (en: 'to your first working build', vi: 'để có bản chạy đầu tiên', ja: '最初の動くビルドまで', ko: '첫 작동 빌드까지'),
  ),
  (
    value: (en: '12 months', vi: '12 tháng', ja: '12か月', ko: '12개월'),
    label: (en: 'code warranty after handover', vi: 'bảo hành code sau bàn giao', ja: '納品後のコード保証', ko: '인도 후 코드 보증'),
  ),
  (
    value: (en: '600', vi: '600', ja: '600問', ko: '600문항'),
    label: (en: 'theory questions in our GPLX learning app', vi: 'câu lý thuyết trong app học GPLX', ja: '学習アプリGPLXの学科問題', ko: '학습 앱 GPLX의 이론 문제'),
  ),
  (
    value: (en: '15 days', vi: '15 ngày', ja: '15日', ko: '15일'),
    label: (en: 'notice to cancel, no lock-in', vi: 'báo trước để dừng, không ràng buộc', ja: '前までの通知で解約可、縛りなし', ko: '전 통지로 해지 가능, 약정 없음'),
  ),
];

abstract final class ClientsText {
  static const L title = (
    en: 'Teams that build with us',
    vi: 'Đối tác làm việc cùng chúng tôi',
    ja: '一緒に開発しているチーム',
    ko: '함께 개발하는 파트너',
  );
}

typedef ClientLogo = ({
  String name,
  String logo,
  int width,
  int height,
  String url,
});

const clientLogos = <ClientLogo>[
  (name: 'Twendee Soft', logo: '/images/clients/twendee.svg', width: 220, height: 57, url: 'https://twendeesoft.com/'),
  (name: 'JVB Corp', logo: '/images/clients/jvb.svg', width: 127, height: 37, url: 'https://jvb-corp.com/vi/'),
  (name: 'ITED', logo: '/images/clients/ited.webp', width: 64, height: 64, url: 'https://ited.edu.vn/'),
  (name: 'VFast Soft', logo: '/images/clients/vfast.webp', width: 152, height: 64, url: 'https://vfastsoft.com/'),
  (name: 'Bfast VN', logo: '/images/clients/bfast.webp', width: 200, height: 42, url: 'https://itviec.com/companies/bfast-system'),
];

abstract final class CrossText {
  static const L title = (
    en: 'Two disciplines, one team',
    vi: 'Hai lĩnh vực, một đội ngũ',
    ja: '2つの専門性を、1つのチームで',
    ko: '두 분야, 한 팀',
  );
  static const L intro = (
    en: 'Most software fails after launch because nobody learns to use it. '
        'We design the product and the learning around it together.',
    vi: 'Nhiều phần mềm thất bại sau khi ra mắt vì không ai học cách dùng. '
        'Chúng tôi thiết kế sản phẩm và cách học đi kèm cùng một lúc.',
    ja: '多くのソフトウェアは、使い方が定着せずリリース後に失敗します。私たちは'
        '製品と、その使い方を学ぶ仕組みを一緒に設計します。',
    ko: '많은 소프트웨어가 출시 후 아무도 사용법을 익히지 않아 실패합니다. 저희는 '
        '제품과 그 사용법을 배우는 방법을 함께 설계합니다.',
  );
  static const L techTitle = (en: 'We build', vi: 'Chúng tôi xây dựng', ja: '開発すること', ko: '만드는 것');
  static const techItems = <L>[
    (en: 'Custom web apps, dashboards and company sites', vi: 'Web app, dashboard và website doanh nghiệp', ja: '業務Webアプリ、ダッシュボード、企業サイト', ko: '맞춤형 웹 앱, 대시보드, 기업 사이트'),
    (en: 'iOS and Android apps from one Flutter codebase', vi: 'App iOS và Android từ một codebase Flutter', ja: 'Flutterの1つのコードでiOS・Androidアプリ', ko: 'Flutter 하나로 만드는 iOS·Android 앱'),
    (en: 'APIs, cloud infrastructure and CI/CD', vi: 'API, hạ tầng cloud và CI/CD', ja: 'API、クラウド基盤、CI/CD', ko: 'API, 클라우드 인프라, CI/CD'),
    (en: 'AI chatbots and RAG over your own documents', vi: 'Chatbot AI và RAG trên tài liệu nội bộ', ja: '社内文書を使うAIチャットボットとRAG', ko: '사내 문서 기반 AI 챗봇과 RAG'),
  ];
  static const L eduTitle = (en: 'We teach', vi: 'Chúng tôi hướng dẫn', ja: '伝えること', ko: '가르치는 것');
  static const eduItems = <L>[
    (en: 'Learning apps, like GPLX for Vietnam driving theory', vi: 'Ứng dụng học tập, như GPLX ôn thi lý thuyết lái xe', ja: 'ベトナム運転免許の学科対策アプリGPLXなどの学習アプリ', ko: '베트남 운전면허 이론 학습 앱 GPLX 같은 학습 앱'),
    (en: 'Plain-language AI guides for small business owners', vi: 'Hướng dẫn AI dễ hiểu cho chủ doanh nghiệp nhỏ', ja: '中小企業オーナー向けのわかりやすいAIガイド', ko: '소상공인을 위한 쉬운 AI 가이드'),
    (en: 'Clear handover docs: source code, API docs and access', vi: 'Tài liệu bàn giao rõ ràng: mã nguồn, tài liệu API và quyền truy cập', ja: 'わかりやすい納品資料：ソースコード、API仕様、アクセス権', ko: '명확한 인도 문서: 소스 코드, API 문서, 접근 권한'),
    (en: 'Education clients and partners such as ITED and UDIKA', vi: 'Khách hàng và đối tác giáo dục như ITED và UDIKA', ja: 'ITEDやUDIKAなど教育分野の顧客・パートナー', ko: 'ITED, UDIKA 등 교육 분야 고객과 파트너'),
  ];
}

abstract final class ServicesText {
  static const L title = (
    en: 'Software development services',
    vi: 'Dịch vụ phát triển phần mềm',
    ja: 'ソフトウェア開発サービス',
    ko: '소프트웨어 개발 서비스',
  );
  static const L intro = (
    en: 'Hire one developer or a whole team. Each area has its own reviewers, '
        'so the person who writes your code is never the only one who checks it.',
    vi: 'Thuê một lập trình viên hoặc cả đội. Mỗi mảng có người review riêng, '
        'nên người viết code không bao giờ là người duy nhất kiểm tra nó.',
    ja: 'エンジニア1名からチーム単位まで。分野ごとにレビュー担当がいるため、'
        'コードを書いた本人だけがチェックすることはありません。',
    ko: '개발자 한 명부터 팀 단위까지 가능합니다. 분야마다 리뷰어가 따로 있어, '
        '코드를 작성한 사람만 검토하는 일은 없습니다.',
  );
}

typedef Service = ({L title, L body, String stack});

const services = <Service>[
  (
    title: (en: 'Web development', vi: 'Phát triển web', ja: 'Web開発', ko: '웹 개발'),
    body: (en: 'Company websites, portals and internal systems with roles and permissions.', vi: 'Website doanh nghiệp, cổng thông tin và hệ thống nội bộ nhiều vai trò.', ja: '企業サイト、ポータル、権限管理のある社内システム。', ko: '기업 사이트, 포털, 권한 관리가 있는 사내 시스템.'),
    stack: 'Next.js · React · Laravel',
  ),
  (
    title: (en: 'Mobile apps', vi: 'Ứng dụng di động', ja: 'モバイルアプリ', ko: '모바일 앱'),
    body: (en: 'One codebase for iOS and Android. We publish to both stores for you.', vi: 'Một codebase cho iOS và Android. Chúng tôi đưa app lên cả hai store.', ja: 'iOSとAndroidを1つのコードで。両ストアへの公開も代行します。', ko: 'iOS와 Android를 하나의 코드로. 양쪽 스토어 출시까지 대행합니다.'),
    stack: 'Flutter · React Native',
  ),
  (
    title: (en: 'Backend and APIs', vi: 'Backend và API', ja: 'バックエンド・API', ko: '백엔드·API'),
    body: (en: 'REST and GraphQL services, delivered with API documentation.', vi: 'Dịch vụ REST và GraphQL, bàn giao kèm tài liệu API.', ja: 'REST・GraphQLのサービスをAPI仕様書付きで納品。', ko: 'REST·GraphQL 서비스를 API 문서와 함께 인도.'),
    stack: 'Node · Go · .NET · PostgreSQL',
  ),
  (
    title: (en: 'AI and data', vi: 'AI và dữ liệu', ja: 'AI・データ', ko: 'AI·데이터'),
    body: (en: 'LLM features, retrieval over your internal data, pipelines and reporting.', vi: 'Tính năng LLM, truy xuất dữ liệu nội bộ, pipeline và báo cáo.', ja: 'LLM機能、社内データの検索、データパイプラインとレポート。', ko: 'LLM 기능, 사내 데이터 검색, 데이터 파이프라인과 리포트.'),
    stack: 'LLM · RAG · Python',
  ),
  (
    title: (en: 'EdTech platforms', vi: 'Nền tảng EdTech', ja: 'EdTechプラットフォーム', ko: '에듀테크 플랫폼'),
    body: (en: 'Quiz engines, mock exams, live quiz shows, progress tracking and content tools.', vi: 'Hệ thống câu hỏi, thi thử, gameshow trực tiếp, theo dõi tiến độ và công cụ nội dung.', ja: 'クイズエンジン、模擬試験、ライブクイズ、進捗管理、コンテンツツール。', ko: '퀴즈 엔진, 모의고사, 라이브 퀴즈쇼, 진도 관리, 콘텐츠 도구.'),
    stack: 'Flutter · Firebase · Web',
  ),
  (
    title: (en: 'UI and UX design', vi: 'Thiết kế UI/UX', ja: 'UI/UXデザイン', ko: 'UI/UX 디자인'),
    body: (en: 'Design systems and clickable prototypes before the first line of code.', vi: 'Design system và prototype bấm thử trước khi viết dòng code đầu tiên.', ja: 'コードを書く前に、デザインシステムと操作できるプロトタイプを。', ko: '코드 작성 전에 디자인 시스템과 클릭 가능한 프로토타입부터.'),
    stack: 'Figma',
  ),
  (
    title: (en: 'QA and testing', vi: 'QA và kiểm thử', ja: 'QA・テスト', ko: 'QA·테스트'),
    body: (en: 'Manual and automated tests that must pass before code is merged.', vi: 'Kiểm thử thủ công và tự động, phải đạt trước khi merge code.', ja: 'マージ前に必ず通過する手動・自動テスト。', ko: '머지 전에 반드시 통과해야 하는 수동·자동 테스트.'),
    stack: 'Automated · Manual',
  ),
  (
    title: (en: 'DevOps and cloud', vi: 'DevOps và cloud', ja: 'DevOps・クラウド', ko: 'DevOps·클라우드'),
    body: (en: 'CI/CD, monitoring and infrastructure cost reviews.', vi: 'CI/CD, giám sát và tối ưu chi phí hạ tầng.', ja: 'CI/CD、監視、インフラコストの見直し。', ko: 'CI/CD, 모니터링, 인프라 비용 점검.'),
    stack: 'AWS · GCP · Docker · Kubernetes',
  ),
  (
    title: (en: 'Dedicated team and support', vi: 'Đội riêng và bảo trì', ja: '専属チーム・保守', ko: '전담 팀·유지보수'),
    body: (en: 'Monthly developers in your time zone, with a 4-hour response time on production issues.', vi: 'Lập trình viên theo tháng làm theo múi giờ của bạn, phản hồi sự cố trong 4 giờ.', ja: 'お客様の時間帯で働く月額エンジニア。本番障害には4時間以内に対応。', ko: '고객 시간대에 맞춰 일하는 월 단위 개발자. 운영 장애는 4시간 내 대응.'),
    stack: 'JST · KST · CET',
  ),
];

abstract final class WorkText {
  static const L title = (
    en: 'Products we helped build',
    vi: 'Sản phẩm chúng tôi đã tham gia',
    ja: '開発に携わったプロダクト',
    ko: '함께 만든 제품',
  );
  static const L intro = (
    en: 'Apps in daily use in Vietnam, Japan and across Asia, built with our '
        'clients\' teams. Each one opens in its store or on the web.',
    vi: 'Các ứng dụng đang được dùng hằng ngày tại Việt Nam, Nhật Bản và châu Á, '
        'xây dựng cùng đội ngũ của khách hàng. Mỗi thẻ mở ứng dụng trên store hoặc web.',
    ja: 'ベトナム、日本、アジア各地で日々使われているアプリを、お客様のチームと'
        '一緒に開発しました。各カードからストアまたはWebで開けます。',
    ko: '베트남, 일본, 아시아 곳곳에서 매일 쓰이는 앱을 고객사 팀과 함께 만들었습니다. '
        '각 카드에서 스토어나 웹으로 바로 열 수 있습니다.',
  );
  static const L open = (en: 'Open', vi: 'Mở', ja: '開く：', ko: '열기:');
  static const L newTab = (en: '(opens in a new tab)', vi: '(mở tab mới)', ja: '（新しいタブで開きます）', ko: '(새 탭에서 열림)');
  static const L screens = (en: 'screens', vi: 'màn hình', ja: 'の画面', ko: '화면');
}

typedef WorkItem = ({
  String name,
  String client,
  String cover,
  L body,
  L market,
  String url,
});

const workItems = <WorkItem>[
  (
    name: 'VinWonders',
    client: 'Vingroup',
    cover: '/images/work/vinwonders-cover.webp',
    body: (en: 'Tickets, itineraries, digital maps and show times for Vietnam\'s largest theme parks.', vi: 'Vé, lịch trình, bản đồ số và giờ biểu diễn cho chuỗi công viên giải trí lớn nhất Việt Nam.', ja: 'ベトナム最大級のテーマパークのチケット、旅程、デジタルマップ、ショー時間。', ko: '베트남 최대 테마파크의 티켓, 일정, 디지털 지도, 공연 시간.'),
    market: (en: 'Vietnam · Travel', vi: 'Việt Nam · Du lịch', ja: 'ベトナム・旅行', ko: '베트남 · 여행'),
    url: 'https://play.google.com/store/apps/details?id=com.vinwonders.app',
  ),
  (
    name: 'GMO Rental DX for owners',
    client: 'GMO ReTech',
    cover: '/images/work/gmo-owner-cover.webp',
    body: (en: 'Rental owners in Japan chat with their manager, read monthly income reports and approve repairs.', vi: 'Chủ nhà cho thuê tại Nhật trao đổi với đơn vị quản lý, xem báo cáo thu nhập và duyệt sửa chữa.', ja: '賃貸オーナーが管理会社とチャットし、月次収支を確認し、修繕を承認できるアプリ。', ko: '일본 임대 오너가 관리회사와 채팅하고, 월별 수익 보고서를 보고, 수리를 승인하는 앱.'),
    market: (en: 'Japan · Real estate', vi: 'Nhật Bản · Bất động sản', ja: '日本・不動産', ko: '일본 · 부동산'),
    url: 'https://play.google.com/store/apps/details?id=com.chintaidx.kanri.owner',
  ),
  (
    name: 'GMO Rental DX for residents',
    client: 'GMO ReTech',
    cover: '/images/work/gmo-resident-cover.webp',
    body: (en: 'Tenants message the management company, get notices and report repairs.', vi: 'Người thuê nhắn tin cho đơn vị quản lý, nhận thông báo và báo sửa chữa.', ja: '入居者が管理会社に連絡し、お知らせを受け取り、修繕を依頼できるアプリ。', ko: '입주자가 관리회사에 연락하고, 공지를 받고, 수리를 요청하는 앱.'),
    market: (en: 'Japan · Real estate', vi: 'Nhật Bản · Bất động sản', ja: '日本・不動産', ko: '일본 · 부동산'),
    url: 'https://play.google.com/store/apps/details?id=com.chintaidx.kanri.resident',
  ),
  (
    name: 'EZ Rx',
    client: 'Zuellig Pharma',
    cover: '/images/work/ezrx-cover.webp',
    body: (en: 'B2B healthcare commerce: search, order, return and pay for pharmaceutical products.', vi: 'Thương mại điện tử B2B ngành dược: tìm, đặt, trả và thanh toán dược phẩm.', ja: '医薬品の検索、注文、返品、支払いができるB2Bヘルスケアコマース。', ko: '의약품 검색, 주문, 반품, 결제를 하는 B2B 헬스케어 커머스.'),
    market: (en: 'Asia · Healthcare', vi: 'Châu Á · Y tế', ja: 'アジア・ヘルスケア', ko: '아시아 · 헬스케어'),
    url: 'https://play.google.com/store/apps/details?id=com.zuelligpharma.ezrxplus',
  ),
  (
    name: 'Prudential customer portal',
    client: 'Prudential Vietnam',
    cover: '/images/work/prudential-cover.webp',
    body: (en: 'Customers manage insurance policies and open an account online.', vi: 'Khách hàng quản lý hợp đồng bảo hiểm và tạo tài khoản trực tuyến.', ja: 'お客様が保険契約を管理し、オンラインでアカウントを作成できるWebアプリ。', ko: '고객이 보험 계약을 관리하고 온라인으로 계정을 만드는 웹 앱.'),
    market: (en: 'Vietnam · Insurance', vi: 'Việt Nam · Bảo hiểm', ja: 'ベトナム・保険', ko: '베트남 · 보험'),
    url: 'https://prukhachhang.prudential.com.vn/app/onboarding/welcome',
  ),
  (
    name: 'Ai là Trạng Nguyên?',
    client: 'UDIKA',
    cover: '/images/work/udika-trangnguyen.webp',
    body: (en: 'A live quiz show styled on Vietnam\'s imperial exams. Questions appear on the LED screen, players answer on their phones with a 6-digit PIN, and rankings follow every question. No app to install.', vi: 'Gameshow khoa cử trực tiếp: câu hỏi hiện trên màn LED, sĩ tử trả lời trên điện thoại bằng mã PIN 6 số, bảng vàng xướng danh sau mỗi câu. Không cần cài app.', ja: 'ベトナムの科挙をテーマにしたライブクイズ。問題はLEDスクリーンに表示され、参加者は6桁のPINでスマホから回答し、毎問ごとに順位を発表。アプリ不要。', ko: '베트남 과거 시험을 테마로 한 라이브 퀴즈쇼. 문제는 LED 화면에 뜨고, 참가자는 6자리 PIN으로 휴대폰에서 답하며, 문제마다 순위가 발표됩니다. 앱 설치 불필요.'),
    market: (en: 'Vietnam · Events and learning', vi: 'Việt Nam · Sự kiện và học tập', ja: 'ベトナム・イベント／学習', ko: '베트남 · 이벤트·학습'),
    url: 'https://trangnguyen.udika.com.vn/',
  ),
  (
    name: 'UDIKA Event Studio',
    client: 'UDIKA',
    cover: '/images/work/udika-studio.webp',
    body: (en: 'Plan events and team-building days in 3D in the browser: place 450+ props, stages and tents on a real site, switch between 3D and 2D floor plans, and export images.', vi: 'Dựng mặt bằng sự kiện, team building 3D ngay trên trình duyệt: đặt hơn 450 đạo cụ, sân khấu, nhà bạt lên địa điểm, chuyển giữa 3D và mặt bằng 2D, xuất ảnh.', ja: 'イベントやチームビルディングの会場をブラウザ上で3D設計。450点以上の小道具、ステージ、テントを配置し、3Dと2D平面図を切り替えて画像を書き出せます。', ko: '이벤트와 팀빌딩 현장을 브라우저에서 3D로 설계합니다. 450개 이상의 소품, 무대, 텐트를 배치하고 3D와 2D 평면도를 오가며 이미지로 내보낼 수 있습니다.'),
    market: (en: 'Vietnam · Events', vi: 'Việt Nam · Sự kiện', ja: 'ベトナム・イベント', ko: '베트남 · 이벤트'),
    url: 'https://studio.udika.com.vn/',
  ),
];

abstract final class LearnText {
  static const L title = (
    en: 'Products we build and run ourselves',
    vi: 'Sản phẩm chúng tôi tự xây dựng và vận hành',
    ja: '自社で開発・運営しているプロダクト',
    ko: '직접 만들고 운영하는 제품',
  );
  static const L intro = (
    en: 'The "Edu" in our name is not decoration. We design, build and run '
        'our own apps, from learning tools to small everyday web apps, and '
        'they teach us what works for real users.',
    vi: 'Chữ "Edu" trong tên không phải để trang trí. Chúng tôi tự thiết kế, '
        'xây dựng và vận hành ứng dụng của mình, từ công cụ học tập đến web app '
        'nhỏ dùng hằng ngày, và học từ người dùng thật.',
    ja: '社名の「Edu」は飾りではありません。学習ツールから日常で使える小さなWeb'
        'アプリまで、自社で設計・開発・運営し、実際のユーザーから学んでいます。',
    ko: '이름의 "Edu"는 장식이 아닙니다. 학습 도구부터 일상에서 쓰는 작은 웹 앱까지 '
        '직접 설계·개발·운영하며 실제 사용자에게서 배웁니다.',
  );
  static const L details = (en: 'Read more', vi: 'Xem chi tiết', ja: '詳しく見る', ko: '자세히 보기');
  static const L all = (en: 'See all products', vi: 'Xem tất cả sản phẩm', ja: 'すべての製品を見る', ko: '모든 제품 보기');
}

/// How many products the home page shows before linking to /products.
const homeProductCount = 6;

abstract final class ProductsPageText {
  static const L kicker = (en: 'Products by Cross Tech Edu', vi: 'Sản phẩm của Cross Tech Edu', ja: 'Cross Tech Eduの自社製品', ko: 'Cross Tech Edu의 자체 제품');
  static const L title = (
    en: 'Apps we design, build and run ourselves.',
    vi: 'Những ứng dụng chúng tôi tự thiết kế, xây dựng và vận hành.',
    ja: '自分たちで設計し、開発し、運営しているアプリ。',
    ko: '직접 설계하고, 개발하고, 운영하는 앱.',
  );
  static const L lead = (
    en: 'From learning tools and family apps to everyday web apps, each one '
        'was designed and coded by our own team in Hanoi. Open any of them, '
        'and if you need something similar, tell us about it.',
    vi: 'Từ công cụ học tập, ứng dụng gia đình đến web app dùng hằng ngày, mỗi '
        'sản phẩm đều do chính đội ngũ của chúng tôi tại Hà Nội thiết kế và lập '
        'trình. Mở thử bất kỳ sản phẩm nào, và nếu bạn cần một ứng dụng tương tự, '
        'hãy trao đổi với chúng tôi.',
    ja: '学習ツールや家族向けアプリから日常で使えるWebアプリまで、すべてハノイの'
        '自社チームが設計・開発しました。気軽に試してみて、似たものが必要なら'
        'ご相談ください。',
    ko: '학습 도구와 가족 앱부터 일상에서 쓰는 웹 앱까지, 모두 하노이의 저희 팀이 '
        '직접 설계하고 개발했습니다. 직접 써 보시고, 비슷한 것이 필요하면 '
        '알려 주세요.',
  );
  static const L listTitle = (en: 'All products', vi: 'Tất cả sản phẩm', ja: '製品一覧', ko: '전체 제품');
  static const L countLabel = (en: 'products', vi: 'sản phẩm', ja: '製品', ko: '개 제품');
  static const L storeLabel = (en: 'on the App Store', vi: 'trên App Store', ja: 'App Storeで配信', ko: 'App Store 출시');
  static const L webLabel = (en: 'live on the web', vi: 'đang chạy trên web', ja: 'Webで公開中', ko: '웹에서 이용 가능');
  static const L contactTitle = (
    en: 'Need an app like one of these?',
    vi: 'Bạn cần một ứng dụng như thế này?',
    ja: 'このようなアプリが必要ですか？',
    ko: '이런 앱이 필요하신가요?',
  );
}

typedef OwnProduct = ({
  String name,
  String cover,
  L tagline,
  L body,
  L status,
  String url,
  String? androidUrl,
});

const L onAppStore = (en: 'On the App Store', vi: 'Đã có trên App Store', ja: 'App Storeで配信中', ko: 'App Store 출시');
const L comingSoon = (en: 'Coming soon', vi: 'Sắp ra mắt', ja: '近日公開', ko: '출시 예정');
const L onWeb = (en: 'Live on the web', vi: 'Đang chạy trên web', ja: 'Webで公開中', ko: '웹에서 이용 가능');

const ownProducts = <OwnProduct>[
  (
    name: 'GPLX',
    cover: '/images/products/gplx.webp',
    tagline: (en: 'Vietnam driving theory test prep', vi: 'Ôn thi lý thuyết lái xe', ja: 'ベトナム運転免許の学科試験対策', ko: '베트남 운전면허 이론 시험 대비'),
    body: (en: '600 questions across 15 licence classes, timed mock tests, road signs and memory tips. Free, with no ads.', vi: '600 câu hỏi cho 15 hạng bằng, thi thử tính giờ, biển báo và mẹo ghi nhớ. Miễn phí, không quảng cáo.', ja: '15種類の免許区分に対応した600問、時間制限付き模擬試験、道路標識、暗記のコツ。無料・広告なし。', ko: '15개 면허 등급의 600문항, 시간 제한 모의고사, 도로 표지판, 암기 팁. 무료, 광고 없음.'),
    status: onAppStore,
    url: '$sisterSite/projects/gplx/',
    androidUrl: 'https://play.google.com/store/apps/details?id=com.crosstechedu.gplx',
  ),
  (
    name: 'Fast Notes',
    cover: '/images/products/fast-notes.webp',
    tagline: (en: 'Paste a message, get the appointment', vi: 'Dán tin nhắn, ra lịch hẹn', ja: 'メッセージを貼るだけで予定に', ko: '메시지를 붙여 넣으면 일정으로'),
    body: (en: 'Paste a chat message, snap a notice or say a sentence. Fast Notes pulls out events, reminders, notes and phone numbers, including lunar dates, and adds them to your calendar and contacts. The AI runs on your phone, offline.', vi: 'Dán tin nhắn Zalo, Messenger, chụp tờ thông báo hoặc nói một câu. Fast Notes tách ra lịch hẹn, lời nhắc, ghi chú, số điện thoại, hiểu cả âm lịch, rồi thêm vào Lịch và Danh bạ. AI chạy ngay trên máy, không cần mạng.', ja: 'チャットのメッセージを貼る、お知らせを撮る、または話しかけるだけ。予定、リマインダー、メモ、電話番号を旧暦も含めて抜き出し、カレンダーと連絡先に追加します。AIは端末上でオフライン動作。', ko: '채팅 메시지를 붙여 넣거나, 안내문을 찍거나, 한 문장을 말하면 됩니다. 일정, 알림, 메모, 전화번호를 음력까지 인식해 캘린더와 연락처에 추가합니다. AI는 기기에서 오프라인으로 작동합니다.'),
    status: onAppStore,
    url: 'https://apps.apple.com/us/app/fast-notes-ai-notes-events/id6832430862',
    androidUrl: 'https://play.google.com/store/apps/details?id=com.crosstechedu.com.fastnotes',
  ),
  (
    name: 'FamHub',
    cover: '/images/products/famhub.webp',
    tagline: (en: 'Know your kids got there safely', vi: 'Biết con đã đến nơi an toàn', ja: '子どもの無事な到着がわかる', ko: '아이가 안전하게 도착했는지 확인'),
    body: (en: 'Alerts when a child reaches school or leaves home, live location when shared, and to-dos the family keeps together.', vi: 'Báo khi con đến trường hoặc rời nhà, vị trí trực tiếp khi con chia sẻ, và việc cần làm chung cả nhà.', ja: '子どもが学校に着いた・家を出たときに通知。共有時はリアルタイムの位置情報、家族で使うToDoも。', ko: '아이가 학교에 도착하거나 집을 나서면 알림, 공유 시 실시간 위치, 가족이 함께 쓰는 할 일 목록.'),
    status: onAppStore,
    url: '$sisterSite/projects/fam-hub/',
    androidUrl: 'https://play.google.com/store/apps/details?id=com.crosstechedu.kidscare',
  ),
  (
    name: 'Gia Phả Việt',
    cover: '/images/products/giaphaviet.webp',
    tagline: (en: 'Your family tree, Vietnamese style', vi: 'Gia phả dòng họ, theo cách người Việt', ja: 'ベトナム式の家系図アプリ', ko: '베트남식 가계도 앱'),
    body: (en: 'Record a family tree across many generations, get reminders for death anniversaries by the lunar calendar, look up how relatives address each other, and keep the family\'s records in one place.', vi: 'Ghi chép cây gia phả nhiều đời, nhắc ngày giỗ theo âm lịch, tra cứu cách xưng hô và lưu phả ký, tộc ước của dòng họ, tất cả trong một ứng dụng.', ja: '何世代にもわたる家系図を記録し、旧暦の命日をお知らせ。親族の呼び方を調べ、一族の記録もまとめて保管できます。', ko: '여러 세대의 가계도를 기록하고, 음력 기일을 알려 주며, 친척 간 호칭을 찾아보고, 집안의 기록을 한곳에 보관합니다.'),
    status: onWeb,
    url: 'https://giaphaviet.crosstechedu.com/',
    androidUrl: null,
  ),
  (
    name: 'Jobs Analysis',
    cover: '/images/products/jobs-analysis.webp',
    tagline: (en: 'Vietnam\'s IT job market at a glance', vi: 'Thị trường tuyển dụng IT trong một màn hình', ja: 'ベトナムのIT求人市場をひと目で', ko: '베트남 IT 채용 시장을 한눈에'),
    body: (en: 'A live dashboard of open IT jobs in Hanoi, Da Nang and Ho Chi Minh City: median salaries, the mix of roles, the most requested skills and the companies hiring, filterable by city and level.', vi: 'Bảng phân tích tin tuyển dụng IT đang mở tại Hà Nội, Đà Nẵng, TP.HCM: lương trung vị, cơ cấu nhóm nghề, kỹ năng được nhắc nhiều và các công ty đang tuyển, lọc theo thành phố và cấp bậc.', ja: 'ハノイ、ダナン、ホーチミン市で募集中のIT求人のダッシュボード。給与の中央値、職種の構成、求められるスキル、採用中の企業を、都市とレベルで絞り込めます。', ko: '하노이, 다낭, 호찌민시의 IT 채용 공고 대시보드. 급여 중앙값, 직군 구성, 많이 요구되는 기술, 채용 중인 회사를 도시와 직급별로 볼 수 있습니다.'),
    status: onWeb,
    url: 'https://jobs-analysis.crosstechedu.com/overview',
    androidUrl: null,
  ),
  (
    name: 'Random Ăn',
    cover: '/images/products/random-an.webp',
    tagline: (en: 'Can\'t decide what to eat? Spin the wheel', vi: 'Hôm nay ăn gì? Để vòng quay quyết định', ja: '何を食べるか迷ったらルーレットで', ko: '뭐 먹을지 고민될 땐 룰렛으로'),
    body: (en: 'Finds places to eat or drink within 1–5 km, filters by rating, recent reviews and opening hours, then spins a wheel to pick one.', vi: 'Tìm quán ăn, quán nước trong bán kính 1–5 km, lọc theo điểm review, review gần đây và giờ mở cửa, rồi quay vòng để chọn một quán.', ja: '半径1〜5kmの飲食店を探し、評価・最近のレビュー・営業時間で絞り込み、ルーレットで1軒を選びます。', ko: '반경 1~5km의 식당·카페를 찾아 평점, 최근 리뷰, 영업 시간으로 거른 뒤 룰렛으로 한 곳을 골라 줍니다.'),
    status: onWeb,
    url: 'https://random-an.crosstechedu.com/',
    androidUrl: null,
  ),
  (
    name: 'Punch Calm',
    cover: '/images/products/punch-calm.webp',
    tagline: (en: 'Punch the stress away in one minute', vi: 'Đấm một phút cho nhẹ lòng', ja: '1分間パンチでストレス発散', ko: '1분 펀치로 스트레스 해소'),
    body: (en: 'A browser game: punch opponents that pop out of boxes, with your real hands through the camera or with a mouse. Camera images stay on your device.', vi: 'Game trên trình duyệt: đấm đối thủ bật ra từ hộp bằng tay thật qua camera hoặc bằng chuột. Hình ảnh camera chỉ xử lý trên máy bạn.', ja: '箱から飛び出す相手を、カメラ越しの本物の手かマウスでパンチするブラウザゲーム。カメラ映像は端末内だけで処理されます。', ko: '상자에서 튀어나오는 상대를 카메라 앞 실제 손이나 마우스로 치는 브라우저 게임. 카메라 영상은 기기 안에서만 처리됩니다.'),
    status: onWeb,
    url: 'https://punch-calm.crosstechedu.com/',
    androidUrl: null,
  ),
  (
    name: 'FaceFind',
    cover: '/images/products/facefind.webp',
    tagline: (en: 'Find event photos with a selfie', vi: 'Tìm ảnh sự kiện bằng selfie', ja: 'セルフィーでイベント写真を検索', ko: '셀카로 행사 사진 찾기'),
    body: (en: 'Organisers share a QR code. Guests take a selfie and download only the photos they appear in, with nothing to install.', vi: 'Ban tổ chức chia sẻ mã QR. Khách chụp selfie và tải đúng ảnh có mình, không cần cài app.', ja: '主催者がQRコードを共有。参加者はセルフィーを撮るだけで、自分が写った写真だけをダウンロードできます。インストール不要。', ko: '주최자가 QR 코드를 공유하면, 참가자는 셀카 한 장으로 자신이 나온 사진만 내려받습니다. 설치 불필요.'),
    status: onWeb,
    url: 'https://face-find.crosstechedu.com/',
    androidUrl: null,
  ),

  (
    name: 'BandBerserk',
    cover: '/images/products/bandberserk.webp',
    tagline: (en: 'Daily IELTS practice', vi: 'Luyện IELTS mỗi ngày', ja: '毎日のIELTS対策', ko: '매일 하는 IELTS 연습'),
    body: (
      en: 'Practice all four skills with a plan shaped by your goals, available time and recurring mistakes.',
      vi: 'Luyện cả bốn kỹ năng theo kế hoạch dựa trên mục tiêu, thời gian rảnh và những lỗi bạn hay gặp.',
      ja: '目標、学習時間、繰り返し間違えるポイントに合わせて4技能を練習します。',
      ko: '목표, 학습 시간, 자주 틀리는 부분에 맞춘 계획으로 네 가지 영역을 연습하세요.',
    ),
    status: onWeb,
    url: '/blog/bandberserk',
    androidUrl: null,
  ),
  (
    name: 'Lingo Sings',
    cover: '/images/products/lingo-sings.webp',
    tagline: (en: 'Learn languages through songs', vi: 'Học ngoại ngữ qua bài hát', ja: '歌で外国語を学ぶ', ko: '노래로 외국어 배우기'),
    body: (en: 'Learn Chinese, Japanese, Korean and English from the songs you love: look up lyrics by title, read the romanisation, practise writing, train your listening and review vocabulary with flashcards.', vi: 'Học tiếng Trung, Nhật, Hàn, Anh qua chính những bài hát bạn thích: tìm lời theo tên bài, đọc phiên âm, tập viết, luyện nghe và ôn từ vựng bằng thẻ nhớ.', ja: '好きな曲で中国語・日本語・韓国語・英語を学べます。曲名から歌詞を検索し、読み（ピンイン等）を確認し、書き取りやリスニング、単語カードでの復習ができます。', ko: '좋아하는 노래로 중국어·일본어·한국어·영어를 배웁니다. 곡명으로 가사를 찾고, 발음 표기를 읽고, 쓰기·듣기 연습과 단어 카드 복습을 할 수 있습니다.'),
    status: onWeb,
    url: 'https://lingo-sings.crosstechedu.com/',
    androidUrl: null,
  ),
  (
    name: 'One Post',
    cover: '/images/products/onepost-calendar.webp',
    tagline: (en: 'Schedule posts to every social network', vi: 'Lên lịch đăng bài lên mọi mạng xã hội', ja: 'あらゆるSNSへ投稿を予約', ko: '모든 소셜 네트워크에 게시물 예약'),
    body: (en: 'Write a post once and schedule it to Facebook, Instagram, TikTok, YouTube, LinkedIn and 20+ other channels. One shared content calendar for the team, with performance tracking per channel.', vi: 'Soạn bài một lần, lên lịch đăng lên Facebook, Instagram, TikTok, YouTube, LinkedIn và hơn 20 kênh khác. Một lịch nội dung chung cho cả nhóm, theo dõi hiệu quả từng kênh.', ja: '投稿を一度作成すれば、Facebook、Instagram、TikTok、YouTube、LinkedInなど20以上のチャネルに予約投稿できます。チーム共通のコンテンツカレンダーとチャネル別の成果確認に対応。', ko: '게시물을 한 번 작성해 Facebook, Instagram, TikTok, YouTube, LinkedIn 등 20개 이상의 채널에 예약 게시합니다. 팀 공용 콘텐츠 캘린더와 채널별 성과 확인을 지원합니다.'),
    status: onWeb,
    url: 'https://onepost.crosstechedu.com/auth',
    androidUrl: null,
  ),
  (
    name: 'LiD · Einbürgerungstest',
    cover: '/images/products/lid.webp',
    tagline: (en: 'German citizenship test prep', vi: 'Ôn thi quốc tịch Đức', ja: 'ドイツ国籍取得テストの対策', ko: '독일 귀화 시험 대비'),
    body: (en: 'All 460 official questions of the Einbürgerungstest with translations and short explanations in 8 languages, a 33-question mock exam and offline study.', vi: 'Đủ 460 câu hỏi chính thức của bài thi nhập quốc tịch Đức, kèm bản dịch và giải thích ngắn bằng 8 thứ tiếng, thi thử 33 câu và học offline.', ja: 'ドイツ国籍取得テスト（Einbürgerungstest）の公式問題460問に、8言語の翻訳と短い解説を付けました。33問の模擬試験とオフライン学習に対応します。', ko: '독일 귀화 시험(Einbürgerungstest) 공식 문제 460개를 8개 언어 번역과 짧은 해설로 제공합니다. 33문항 모의고사와 오프라인 학습을 지원합니다.'),
    status: comingSoon,
    url: 'https://www.crosstechedu.com/en/products/lid/',
    androidUrl: null,
  ),
  (
    name: 'Plant Trees',
    cover: '/images/products/plant-trees.webp',
    tagline: (en: 'Care for a virtual tree', vi: 'Chăm một cái cây ảo', ja: 'バーチャルの木を育てる', ko: '가상 나무 키우기'),
    body: (en: 'Water it, feed it and watch it grow through six stages, with nature sounds in the background.', vi: 'Tưới nước, bón phân và nhìn cây lớn qua sáu giai đoạn, kèm âm thanh thiên nhiên.', ja: '水や肥料をあげて、6つの段階で育つ様子を見守ります。自然の音とともに。', ko: '물과 비료를 주며 여섯 단계로 자라는 나무를 지켜봅니다. 자연의 소리와 함께.'),
    status: comingSoon,
    url: '$sisterSite/projects/plant-trees/',
    androidUrl: null,
  ),
];

abstract final class GuidesText {
  static const L title = (
    en: 'Free AI guides for small business',
    vi: 'Hướng dẫn AI miễn phí cho doanh nghiệp nhỏ',
    ja: '中小企業向けの無料AIガイド',
    ko: '소상공인을 위한 무료 AI 가이드',
  );
  static const L intro = (
    en: 'Step-by-step lessons our team writes for owners with no technical '
        'background. Published on the Cross Tech Edu blog.',
    vi: 'Bài hướng dẫn từng bước đội ngũ viết cho chủ doanh nghiệp không có '
        'nền tảng kỹ thuật. Đăng trên blog Cross Tech Edu.',
    ja: '技術的な知識がない経営者向けに、私たちのチームが書いたステップごとの'
        'ガイドです。Cross Tech Eduのブログで公開しています（英語・ベトナム語）。',
    ko: '기술 배경이 없는 사업자를 위해 저희 팀이 쓴 단계별 가이드입니다. '
        'Cross Tech Edu 블로그에 게시되어 있습니다(영어·베트남어).',
  );
  static const L all = (en: 'Read all guides', vi: 'Đọc tất cả bài viết', ja: 'すべてのガイドを読む', ko: '모든 가이드 보기');
}

abstract final class ProcessText {
  static const L title = (
    en: 'From first message to launch',
    vi: 'Từ tin nhắn đầu tiên đến khi ra mắt',
    ja: '最初のご連絡からリリースまで',
    ko: '첫 연락부터 출시까지',
  );
}

typedef Step = ({L title, L body, L duration});

const processSteps = <Step>[
  (
    title: (en: 'Consult and quote', vi: 'Tư vấn và báo giá', ja: 'ヒアリング・見積もり', ko: '상담·견적'),
    body: (en: 'You send requirements. We ask only what we need to fix the scope.', vi: 'Bạn gửi yêu cầu. Chúng tôi chỉ hỏi những gì cần để chốt phạm vi.', ja: '要件をお送りください。範囲を確定するために必要なことだけ質問します。', ko: '요구사항을 보내 주시면, 범위를 확정하는 데 필요한 것만 질문합니다.'),
    duration: (en: '48 hours', vi: '48 giờ', ja: '48時間', ko: '48시간'),
  ),
  (
    title: (en: 'Scope and contract', vi: 'Phạm vi và hợp đồng', ja: '範囲確定・契約', ko: '범위 확정·계약'),
    body: (en: 'Features, milestones and payment terms in writing before work starts.', vi: 'Tính năng, mốc bàn giao và điều khoản thanh toán được ghi rõ trước khi bắt đầu.', ja: '機能、マイルストーン、支払い条件を着手前に書面で合意します。', ko: '기능, 마일스톤, 지불 조건을 착수 전에 문서로 합의합니다.'),
    duration: (en: '3 days', vi: '3 ngày', ja: '3日', ko: '3일'),
  ),
  (
    title: (en: 'Two-week sprints', vi: 'Sprint 2 tuần', ja: '2週間スプリント', ko: '2주 스프린트'),
    body: (en: 'Every sprint ends with a working build on your staging server.', vi: 'Mỗi sprint kết thúc bằng một bản chạy được trên môi trường staging của bạn.', ja: '各スプリントの終わりに、ステージング環境で動くビルドをお渡しします。', ko: '스프린트마다 스테이징 서버에서 작동하는 빌드를 전달합니다.'),
    duration: (en: 'Every 2 weeks', vi: 'Mỗi 2 tuần', ja: '2週間ごと', ko: '2주마다'),
  ),
  (
    title: (en: 'QA and handover', vi: 'QA và bàn giao', ja: 'QA・納品', ko: 'QA·인도'),
    body: (en: 'Regression tests, then source code, API docs and infrastructure access handed to you.', vi: 'Kiểm thử hồi quy, rồi bàn giao mã nguồn, tài liệu API và quyền truy cập hạ tầng.', ja: '回帰テストの後、ソースコード、API仕様書、インフラのアクセス権をお渡しします。', ko: '회귀 테스트 후 소스 코드, API 문서, 인프라 접근 권한을 넘겨 드립니다.'),
    duration: (en: '1 week', vi: '1 tuần', ja: '1週間', ko: '1주'),
  ),
  (
    title: (en: 'Warranty', vi: 'Bảo hành', ja: '保証', ko: '보증'),
    body: (en: 'Free bug fixes for 12 months. 24/7 operations is a separate plan.', vi: 'Sửa lỗi miễn phí 12 tháng. Vận hành 24/7 là gói riêng.', ja: '12か月間のバグ修正は無料。24時間365日の運用は別プランです。', ko: '12개월간 버그 무상 수정. 24시간 운영은 별도 플랜입니다.'),
    duration: (en: '12 months', vi: '12 tháng', ja: '12か月', ko: '12개월'),
  ),
];

abstract final class PricingText {
  static const L title = (
    en: 'Published prices, no hidden tiers',
    vi: 'Giá công khai, không có gói ẩn',
    ja: '料金は公開、隠れたプランなし',
    ko: '가격 공개, 숨은 요금제 없음',
  );
  static const L body = (
    en: 'Dedicated developers start at 300 USD per month, with PM and QA '
        'included from three developers. Fixed-price company websites start '
        'at 39 USD. A detailed quote arrives within 48 hours.',
    vi: 'Lập trình viên theo tháng từ 6 triệu đồng, miễn phí PM và QA từ 3 '
        'lập trình viên. Website giới thiệu trọn gói từ 999.000 đồng. Báo giá '
        'chi tiết trong 48 giờ.',
    ja: '専属エンジニアは月額300米ドルから。3名以上でPMとQAが無料で付きます。'
        '企業サイトの固定価格は39米ドルから。詳細な見積もりは48時間以内にお届けします。',
    ko: '전담 개발자는 월 300달러부터이며, 3명 이상이면 PM과 QA가 무료로 포함됩니다. '
        '기업 사이트 고정가는 39달러부터. 상세 견적은 48시간 내에 보내 드립니다.',
  );
  static const L amount = (en: '\$300', vi: '6 triệu đ', ja: '\$300', ko: '\$300');
  static const L unit = (
    en: 'starting price per developer, per month',
    vi: 'giá khởi điểm mỗi lập trình viên, mỗi tháng',
    ja: 'エンジニア1名あたりの月額（最低価格）',
    ko: '개발자 1인당 월 시작 가격',
  );
  static const L cta = (en: 'See the full price list', vi: 'Xem bảng giá đầy đủ', ja: '料金表を見る（英語）', ko: '전체 가격표 보기(영어)');
  static const L url = (
    en: '$sisterSite/en/pricing-sme/',
    vi: '$sisterSite/bang-gia/',
    ja: '$sisterSite/en/pricing-sme/',
    ko: '$sisterSite/en/pricing-sme/',
  );
}

typedef Faq = ({L q, L a});

const faqs = <Faq>[
  (
    q: (en: 'What does Cross Tech Edu do?', vi: 'Cross Tech Edu làm gì?', ja: 'Cross Tech Eduは何をしている会社ですか？', ko: 'Cross Tech Edu는 어떤 회사인가요?'),
    a: (en: 'Cross Tech Edu is a software company in Hanoi, Vietnam. We build web apps, mobile apps, backends and AI tools for businesses and schools, and we make our own apps such as the GPLX learning app.', vi: 'Cross Tech Edu là công ty phần mềm tại Hà Nội. Chúng tôi xây dựng web app, mobile app, backend và công cụ AI cho doanh nghiệp, trường học, và tự phát triển ứng dụng như app học GPLX.', ja: 'ベトナム・ハノイのソフトウェア会社です。企業や学校向けにWebアプリ、モバイルアプリ、バックエンド、AIツールを開発し、学習アプリGPLXなどの自社アプリも運営しています。', ko: '베트남 하노이의 소프트웨어 회사입니다. 기업과 학교를 위해 웹 앱, 모바일 앱, 백엔드, AI 도구를 개발하고, 학습 앱 GPLX 같은 자체 앱도 운영합니다.'),
  ),
  (
    q: (en: 'How much does it cost to hire a developer in Vietnam?', vi: 'Thuê lập trình viên tại Việt Nam giá bao nhiêu?', ja: 'ベトナムでエンジニアを雇う費用は？', ko: '베트남 개발자 채용 비용은 얼마인가요?'),
    a: (en: 'Our dedicated developers start at 300 USD per month for a junior, 600 USD for a mid-level and 1,200 USD for a senior developer, full time. PM and QA are included from three developers.', vi: 'Lập trình viên theo tháng của chúng tôi từ 6 triệu đồng/tháng cho junior, 16 triệu cho middle và 36 triệu cho senior, làm toàn thời gian. Miễn phí PM và QA từ 3 lập trình viên.', ja: 'フルタイムの専属エンジニアは、ジュニアが月額300米ドル、ミドルが600米ドル、シニアが1,200米ドルからです。3名以上でPMとQAが含まれます。', ko: '풀타임 전담 개발자는 주니어 월 300달러, 미들 600달러, 시니어 1,200달러부터입니다. 3명 이상이면 PM과 QA가 포함됩니다.'),
  ),
  (
    q: (en: 'Do you build education and e-learning software?', vi: 'Bạn có làm phần mềm giáo dục và e-learning không?', ja: '教育・eラーニングのソフトウェアも開発できますか？', ko: '교육·이러닝 소프트웨어도 개발하나요?'),
    a: (en: 'Yes. We build quiz and mock-exam engines, live quiz shows, progress tracking and content tools. Examples include our GPLX app, with 600 driving theory questions and timed tests, and the "Ai là Trạng Nguyên?" live quiz for UDIKA.', vi: 'Có. Chúng tôi xây dựng hệ thống câu hỏi, thi thử, gameshow trực tiếp, theo dõi tiến độ và công cụ nội dung. Ví dụ: app GPLX với 600 câu lý thuyết và thi thử tính giờ, và gameshow "Ai là Trạng Nguyên?" cho UDIKA.', ja: 'はい。クイズや模擬試験のエンジン、ライブクイズ、進捗管理、コンテンツツールを開発しています。例として、学科600問と時間制限付き試験を備えた自社アプリGPLXや、UDIKA向けのライブクイズ「Ai là Trạng Nguyên?」があります。', ko: '네. 퀴즈·모의고사 엔진, 라이브 퀴즈쇼, 진도 관리, 콘텐츠 도구를 개발합니다. 이론 600문항과 시간 제한 시험을 갖춘 자체 앱 GPLX, UDIKA의 라이브 퀴즈 "Ai là Trạng Nguyên?"이 그 예입니다.'),
  ),
  (
    q: (en: 'How long until I see a working product?', vi: 'Bao lâu thì có sản phẩm chạy được?', ja: '動く製品はいつ見られますか？', ko: '작동하는 제품은 언제 볼 수 있나요?'),
    a: (en: 'You get a working build on your staging server at the end of the first two-week sprint, and a new one every sprint after that.', vi: 'Bạn nhận bản chạy được trên staging khi kết thúc sprint 2 tuần đầu tiên, và một bản mới sau mỗi sprint.', ja: '最初の2週間スプリントの終わりにステージング環境で動くビルドをお渡しし、その後もスプリントごとに更新します。', ko: '첫 2주 스프린트가 끝나면 스테이징 서버에서 작동하는 빌드를 받고, 이후 스프린트마다 새 빌드를 받습니다.'),
  ),
  (
    q: (en: 'Can I cancel the contract?', vi: 'Tôi có thể dừng hợp đồng không?', ja: '契約は解約できますか？', ko: '계약을 해지할 수 있나요?'),
    a: (en: 'Yes. There is no minimum term. Give 15 days\' notice and we hand over everything built so far.', vi: 'Có. Không có thời hạn tối thiểu. Báo trước 15 ngày và chúng tôi bàn giao toàn bộ những gì đã làm.', ja: 'はい。最低契約期間はありません。15日前にご連絡いただければ、それまでの成果物をすべてお渡しします。', ko: '네. 최소 계약 기간이 없습니다. 15일 전에 알려 주시면 그때까지 만든 모든 것을 인도합니다.'),
  ),
  (
    q: (en: 'Which time zones do you work in?', vi: 'Các bạn làm việc theo múi giờ nào?', ja: 'どの時間帯で対応できますか？', ko: '어느 시간대에 맞춰 일하나요?'),
    a: (en: 'Our Hanoi team works overlapping hours with clients in Japan (JST), Korea (KST) and Europe (CET).', vi: 'Đội tại Hà Nội làm việc trùng giờ với khách hàng tại Nhật (JST), Hàn (KST) và châu Âu (CET).', ja: 'ハノイのチームは、日本（JST）、韓国（KST）、欧州（CET）のお客様と重なる時間帯で稼働しています。', ko: '하노이 팀은 한국(KST), 일본(JST), 유럽(CET) 고객과 겹치는 시간에 일합니다.'),
  ),
];

abstract final class FaqText {
  static const L title = (en: 'Questions we hear often', vi: 'Câu hỏi thường gặp', ja: 'よくあるご質問', ko: '자주 묻는 질문');
}

abstract final class ContactText {
  static const L title = (
    en: 'Tell us what you want to build.',
    vi: 'Cho chúng tôi biết bạn muốn xây dựng gì.',
    ja: '作りたいものを教えてください。',
    ko: '만들고 싶은 것을 알려 주세요.',
  );
  static const L body = (
    en: 'Send a short description, your timeline and a rough budget. You will '
        'get a concrete scope and price within 48 hours, not a sales email.',
    vi: 'Gửi mô tả ngắn, thời gian mong muốn và ngân sách dự kiến. Bạn sẽ nhận '
        'phạm vi và giá cụ thể trong 48 giờ, không phải email bán hàng.',
    ja: '簡単な概要、希望スケジュール、おおよその予算をお送りください。48時間以内に、'
        '営業メールではなく具体的な範囲と価格をお返しします。英語・日本語でどうぞ。',
    ko: '간단한 설명, 희망 일정, 대략적인 예산을 보내 주세요. 48시간 내에 영업 메일이 '
        '아닌 구체적인 범위와 가격을 회신드립니다. 영어로 연락 주셔도 됩니다.',
  );
  static const L email = (en: 'Email us', vi: 'Gửi email', ja: 'メールで問い合わせ', ko: '이메일 문의');
  static const L call = (en: 'Call', vi: 'Gọi điện', ja: '電話', ko: '전화');
  static const L zalo = (en: 'Chat on Zalo', vi: 'Nhắn Zalo', ja: 'Zaloでチャット', ko: 'Zalo로 채팅');
  static const L qrAlt = (en: 'Cross Tech Edu Zalo QR code', vi: 'Mã QR Zalo Cross Tech Edu', ja: 'Cross Tech EduのZalo QRコード', ko: 'Cross Tech Edu Zalo QR 코드');
  static const L hours = (
    en: 'Hanoi office · overlapping JST, KST and CET hours',
    vi: 'Văn phòng Hà Nội · làm việc trùng giờ JST, KST và CET',
    ja: 'ハノイオフィス｜JST・KST・CETと重なる時間帯で対応',
    ko: '하노이 사무소 · KST·JST·CET와 겹치는 시간대 대응',
  );
}

// ---------------------------------------------------------------------------
// About
// ---------------------------------------------------------------------------

abstract final class AboutText {
  static const L kicker = (en: 'About Cross Tech Edu', vi: 'Về Cross Tech Edu', ja: 'Cross Tech Eduについて', ko: 'Cross Tech Edu 소개');
  static const L title = (
    en: 'A Hanoi team that builds software and helps people learn it.',
    vi: 'Đội ngũ Hà Nội xây dựng phần mềm và giúp mọi người học cách dùng nó.',
    ja: 'ソフトウェアを作り、使い方まで伝えるハノイのチーム。',
    ko: '소프트웨어를 만들고 사용법까지 돕는 하노이 팀.',
  );
  static const L lead = (
    en: 'CROSS TECH & EDU CO., LTD started with one belief: technology only '
        'helps when people know how to use it. Today we are a software '
        'outsourcing team for clients in Vietnam, Japan, Korea and Europe, '
        'and an EdTech studio that builds its own apps.',
    vi: 'Công ty TNHH Công nghệ và Giáo dục Cross bắt đầu từ một niềm tin: công '
        'nghệ chỉ có ích khi con người biết cách dùng. Hôm nay chúng tôi là đội '
        'outsourcing phần mềm cho khách hàng tại Việt Nam, Nhật, Hàn, châu Âu và '
        'là studio EdTech tự phát triển ứng dụng của mình.',
    ja: 'CROSS TECH & EDU CO., LTDは「テクノロジーは使い方がわかって初めて役に立つ」'
        'という信念から始まりました。現在はベトナム、日本、韓国、欧州のお客様向けの'
        'ソフトウェア開発チームであり、自社アプリを開発するEdTechスタジオでもあります。',
    ko: 'CROSS TECH & EDU CO., LTD는 "기술은 사용법을 알 때 비로소 도움이 된다"는 '
        '믿음에서 시작했습니다. 지금은 베트남, 한국, 일본, 유럽 고객을 위한 소프트웨어 '
        '개발팀이자 자체 앱을 만드는 에듀테크 스튜디오입니다.',
  );
  static const L photoAlt = (en: 'The Cross Tech Edu team in Hanoi', vi: 'Đội ngũ Cross Tech Edu tại Hà Nội', ja: 'ハノイのCross Tech Eduチーム', ko: '하노이의 Cross Tech Edu 팀');
  static const L storyTitle = (en: 'What we do', vi: 'Chúng tôi làm gì', ja: '私たちの仕事', ko: '하는 일');
  static const story = <L>[
    (
      en: 'On the technology side, we build web apps, mobile apps, backends '
          'and AI features for companies such as Vingroup, GMO ReTech, '
          'Zuellig Pharma, Prudential Vietnam and UDIKA, alongside partners '
          'Twendee Soft, JVB Corp, ITED, VFast Soft and Bfast VN.',
      vi: 'Về công nghệ, chúng tôi xây dựng web app, mobile app, backend và tính '
          'năng AI cho các doanh nghiệp như Vingroup, GMO ReTech, Zuellig Pharma, '
          'Prudential Việt Nam và UDIKA, cùng các đối tác Twendee Soft, JVB Corp, '
          'ITED, VFast Soft và Bfast VN.',
      ja: 'テクノロジー面では、Vingroup、GMO ReTech、Zuellig Pharma、Prudential '
          'ベトナム、UDIKAなどの企業向けにWebアプリ、モバイルアプリ、バックエンド、'
          'AI機能を開発しています。Twendee Soft、JVB Corp、ITED、VFast Soft、'
          'Bfast VNとも協力しています。',
      ko: '기술 측면에서는 Vingroup, GMO ReTech, Zuellig Pharma, Prudential 베트남, '
          'UDIKA 등을 위해 웹 앱, 모바일 앱, 백엔드, AI 기능을 개발하며, Twendee Soft, '
          'JVB Corp, ITED, VFast Soft, Bfast VN과 협력하고 있습니다.',
    ),
    (
      en: 'On the education side, we run our own products, such as the GPLX '
          'driving theory app, and publish free, plain-language AI guides for '
          'small business owners. We also train and supply IT talent for the '
          'industry.',
      vi: 'Về giáo dục, chúng tôi vận hành sản phẩm của riêng mình như ứng dụng ôn '
          'thi GPLX, và xuất bản hướng dẫn AI miễn phí, dễ hiểu cho chủ doanh '
          'nghiệp nhỏ. Song song là đào tạo và cung ứng nhân lực IT.',
      ja: '教育面では、運転免許学科対策アプリGPLXなどの自社製品を運営し、中小企業'
          'オーナー向けのわかりやすい無料AIガイドを公開しています。IT人材の育成と'
          '供給も行っています。',
      ko: '교육 측면에서는 운전면허 이론 앱 GPLX 같은 자체 제품을 운영하고, 소상공인을 '
          '위한 쉬운 무료 AI 가이드를 발행합니다. IT 인재 양성과 공급도 하고 있습니다.',
    ),
  ];
  static const L valuesTitle = (en: 'What guides us', vi: 'Điều định hướng chúng tôi', ja: '私たちの指針', ko: '우리의 지향점');
  static const L vision = (en: 'Vision', vi: 'Tầm nhìn', ja: 'ビジョン', ko: '비전');
  static const L visionBody = (
    en: 'A bridge of knowledge, where technology opens the way to open, '
        'equal and creative education for every generation.',
    vi: 'Trở thành cầu nối tri thức, nơi công nghệ mở lối cho một nền giáo dục '
        'khai phóng, bình đẳng và sáng tạo cho mọi thế hệ.',
    ja: 'テクノロジーが、すべての世代に開かれた平等で創造的な教育への道をひらく、'
        '知識の架け橋になること。',
    ko: '기술이 모든 세대에게 열린, 평등하고 창의적인 교육의 길을 여는 지식의 다리가 '
        '되는 것.',
  );
  static const L mission = (en: 'Mission', vi: 'Sứ mệnh', ja: 'ミッション', ko: '미션');
  static const L missionBody = (
    en: 'Apply modern technology to build complete, practical solutions that '
        'help learners, teachers and businesses grow their skills.',
    vi: 'Ứng dụng công nghệ hiện đại để mang giải pháp toàn diện, thiết thực '
        'giúp người học, giáo viên và doanh nghiệp phát triển kỹ năng.',
    ja: '最新のテクノロジーで、学習者、教師、企業のスキル向上を支える実用的な'
        'ソリューションを届けること。',
    ko: '최신 기술로 학습자, 교사, 기업의 역량 성장을 돕는 실용적인 솔루션을 만드는 것.',
  );
  static const L philosophy = (en: 'Philosophy', vi: 'Triết lý', ja: 'フィロソフィー', ko: '철학');
  static const L philosophyBody = (
    en: 'Learners at the centre, technology as the tool, quality as the '
        'foundation. Technology does not replace people; it spreads what '
        'they know.',
    vi: 'Lấy người học làm trung tâm, công nghệ làm công cụ, chất lượng làm nền '
        'tảng. Công nghệ không thay thế con người, mà lan tỏa tri thức của họ.',
    ja: '学習者を中心に、テクノロジーを道具に、品質を土台に。テクノロジーは人に'
        '代わるものではなく、人の知識を広げるものです。',
    ko: '학습자를 중심에, 기술을 도구로, 품질을 기반으로. 기술은 사람을 대체하지 않고 '
        '사람의 지식을 넓힙니다.',
  );
  static const L teamTitle = (en: 'The people behind it', vi: 'Những người đứng sau', ja: 'チーム紹介', ko: '함께하는 사람들');
  static const L promiseTitle = (en: 'What we promise every client', vi: 'Cam kết với mọi khách hàng', ja: 'すべてのお客様へのお約束', ko: '모든 고객에게 드리는 약속');
  static const promises = <L>[
    (en: 'A working build every two weeks', vi: 'Bản chạy được sau mỗi 2 tuần', ja: '2週間ごとに動くビルド', ko: '2주마다 작동하는 빌드'),
    (en: '12-month code warranty after handover', vi: 'Bảo hành code 12 tháng sau bàn giao', ja: '納品後12か月のコード保証', ko: '인도 후 12개월 코드 보증'),
    (en: '4-hour response on production issues', vi: 'Phản hồi sự cố production trong 4 giờ', ja: '本番障害に4時間以内に対応', ko: '운영 장애 4시간 내 대응'),
    (en: 'No minimum term, 15 days\' notice to stop', vi: 'Không ràng buộc thời hạn, báo trước 15 ngày', ja: '最低契約期間なし、15日前通知で終了', ko: '최소 기간 없음, 15일 전 통지로 종료'),
    (en: 'Source code and infrastructure are yours', vi: 'Mã nguồn và hạ tầng thuộc về bạn', ja: 'ソースコードとインフラはお客様のもの', ko: '소스 코드와 인프라는 고객 소유'),
  ];
  static const L contactPricing = (en: 'Pricing', vi: 'Bảng giá', ja: '料金', ko: '가격');
}

typedef Member = ({String name, L role, L bio, String photo, String? site});

const team = <Member>[
  (
    name: 'Nguyen Quyen Anh (Brian)',
    role: (en: 'CEO and founder', vi: 'CEO và nhà sáng lập', ja: 'CEO・創業者', ko: 'CEO·창업자'),
    bio: (en: 'Advanced programme graduate of Hanoi University of Science and Technology. 10 years as a full-stack developer for multinational clients.', vi: 'Tốt nghiệp chương trình tiên tiến ĐH Bách khoa Hà Nội. 10 năm làm full-stack developer cho khách hàng đa quốc gia.', ja: 'ハノイ工科大学 先進プログラム卒業。多国籍企業向けのフルスタック開発者として10年の経験。', ko: '하노이 과학기술대학교 선진 프로그램 졸업. 다국적 고객을 위한 풀스택 개발 경력 10년.'),
    photo: '/images/team/nguyen-quyen-anh.webp',
    site: 'https://boxingnguyen.github.io/',
  ),
  (
    name: 'Viet Tran',
    role: (en: 'CCO and co-founder', vi: 'CCO và đồng sáng lập', ja: 'CCO・共同創業者', ko: 'CCO·공동 창업자'),
    bio: (en: 'Master of Public Policy, Fulbright University Vietnam. Leads business and investment strategy.', vi: 'Thạc sĩ Chính sách công, ĐH Fulbright Việt Nam. Phụ trách chiến lược kinh doanh và đầu tư.', ja: 'フルブライト大学ベトナム 公共政策修士。事業・投資戦略を担当。', ko: '풀브라이트 베트남 대학교 공공정책 석사. 사업·투자 전략 담당.'),
    photo: '/images/team/viet-tran.webp',
    site: null,
  ),
  (
    name: 'Phung Quang Huy',
    role: (en: 'CTO', vi: 'Giám đốc công nghệ', ja: 'CTO', ko: 'CTO'),
    bio: (en: '12 years in web development and analytics.', vi: '12 năm kinh nghiệm phát triển web và phân tích dữ liệu.', ja: 'Web開発とデータ分析で12年の経験。', ko: '웹 개발과 데이터 분석 경력 12년.'),
    photo: '/images/team/phung-quang-huy.webp',
    site: null,
  ),
  (
    name: 'Tung Tran',
    role: (en: 'Full-stack developer', vi: 'Full-stack developer', ja: 'フルスタック開発者', ko: '풀스택 개발자'),
    bio: (en: '3 years building web and mobile apps.', vi: '3 năm phát triển ứng dụng web và di động.', ja: 'Web・モバイルアプリ開発3年。', ko: '웹·모바일 앱 개발 3년.'),
    photo: '/images/team/tung-tran.webp',
    site: null,
  ),
  (
    name: 'Le Viet Hung',
    role: (en: 'Mobile developer', vi: 'Mobile developer', ja: 'モバイル開発者', ko: '모바일 개발자'),
    bio: (en: '2 years building web and mobile apps.', vi: '2 năm phát triển ứng dụng web và di động.', ja: 'Web・モバイルアプリ開発2年。', ko: '웹·모바일 앱 개발 2년.'),
    photo: '/images/team/le-viet-hung.webp',
    site: null,
  ),
  (
    name: 'Bui Bao Phong',
    role: (en: 'Full-stack developer', vi: 'Full-stack developer', ja: 'フルスタック開発者', ko: '풀스택 개발자'),
    bio: (en: '1 year building web and mobile apps.', vi: '1 năm phát triển ứng dụng web và di động.', ja: 'Web・モバイルアプリ開発1年。', ko: '웹·모바일 앱 개발 1년.'),
    photo: '/images/team/bui-bao-phong.webp',
    site: null,
  ),
];

// ---------------------------------------------------------------------------
// Careers
// ---------------------------------------------------------------------------

abstract final class CareersText {
  static const L title = (en: 'Careers', vi: 'Tuyển dụng', ja: '採用情報', ko: '채용');
  static const L lead = (
    en: 'Open positions at Cross Tech Edu in Hanoi.',
    vi: 'Các vị trí đang tuyển tại Cross Tech Edu, Hà Nội.',
    ja: 'ハノイのCross Tech Eduで募集中のポジション。',
    ko: '하노이 Cross Tech Edu의 채용 중인 포지션.',
  );
  static const L job = (en: 'Position', vi: 'Vị trí', ja: '職種', ko: '직무');
  static const L salary = (en: 'Salary', vi: 'Mức lương', ja: '給与', ko: '급여');
  static const L deadline = (en: 'Apply by', vi: 'Hạn nộp', ja: '応募締切', ko: '마감일');
  static const L salaryUnit = (en: 'million VND', vi: 'triệu VND', ja: '百万ドン', ko: '백만 동');
  static const L empty = (
    en: 'No open positions right now. Send your CV anyway and we will keep it on file.',
    vi: 'Hiện chưa có vị trí đang tuyển. Bạn vẫn có thể gửi CV, chúng tôi sẽ lưu lại.',
    ja: '現在募集中のポジションはありません。履歴書をお送りいただければ保管いたします。',
    ko: '현재 채용 중인 포지션이 없습니다. 이력서를 보내 주시면 보관해 두겠습니다.',
  );
  static const L applyTitle = (en: 'How to apply', vi: 'Cách ứng tuyển', ja: '応募方法', ko: '지원 방법');
  static const L applyBody = (
    en: 'Email your CV with the subject "Your name + position".',
    vi: 'Gửi CV qua email với tiêu đề "Tên + vị trí ứng tuyển".',
    ja: '件名を「氏名＋応募職種」として、履歴書をメールでお送りください。',
    ko: '제목을 "이름 + 지원 직무"로 하여 이력서를 이메일로 보내 주세요.',
  );
}

/// Inbox for CVs (kept from the original careers page).
const careersEmail = 'crosstechedu@gmail.com';

// ---------------------------------------------------------------------------
// Cookie notice and footer
// ---------------------------------------------------------------------------

abstract final class CookieText {
  static const L body = (
    en: 'We use a few cookies to remember your choices, like light or dark mode. No tracking.',
    vi: 'Chúng tôi dùng vài cookie để ghi nhớ lựa chọn của bạn, như chế độ sáng/tối. Không theo dõi.',
    ja: 'ライト／ダークモードなどの設定を記憶するために、少数のCookieを使用します。トラッキングは行いません。',
    ko: '라이트/다크 모드 같은 설정을 기억하기 위해 쿠키 몇 개를 사용합니다. 추적은 하지 않습니다.',
  );
  static const L more = (en: 'Privacy notice', vi: 'Thông báo quyền riêng tư', ja: 'プライバシーについて', ko: '개인정보 안내');
  static const L accept = (en: 'Accept', vi: 'Đồng ý', ja: '同意する', ko: '동의');
  static const L decline = (en: 'Decline', vi: 'Từ chối', ja: '拒否する', ko: '거부');
  static const L label = (en: 'Cookie notice', vi: 'Thông báo cookie', ja: 'Cookieのお知らせ', ko: '쿠키 안내');
}

abstract final class FooterText {
  static const L tagline = (
    en: 'Software and learning products, built in Hanoi.',
    vi: 'Phần mềm và sản phẩm học tập, xây dựng tại Hà Nội.',
    ja: 'ハノイで作る、ソフトウェアと学習プロダクト。',
    ko: '하노이에서 만드는 소프트웨어와 학습 제품.',
  );
  static const L company = (en: 'Company', vi: 'Công ty', ja: '会社', ko: '회사');
  static const L explore = (en: 'Explore', vi: 'Khám phá', ja: 'もっと見る', ko: '더 보기');
  static const L contact = (en: 'Contact', vi: 'Liên hệ', ja: 'お問い合わせ', ko: '연락처');
  static const L pricing = (en: 'Pricing', vi: 'Bảng giá', ja: '料金', ko: '가격');
  static const L products = (en: 'Our products', vi: 'Sản phẩm của chúng tôi', ja: '自社製品', ko: '자체 제품');
  static const L privacy = (en: 'Privacy', vi: 'Quyền riêng tư', ja: 'プライバシー', ko: '개인정보');
  static const L gplxPolicy = (en: 'GPLX privacy policy', vi: 'Chính sách bảo mật GPLX', ja: 'GPLXプライバシーポリシー', ko: 'GPLX 개인정보 처리방침');
  static const L rights = (en: 'All rights reserved.', vi: 'Bảo lưu mọi quyền.', ja: 'All rights reserved.', ko: 'All rights reserved.');
  static const L legal = (en: 'CROSS TECH & EDU CO., LTD', vi: 'Công ty TNHH Công nghệ và Giáo dục Cross', ja: 'CROSS TECH & EDU CO., LTD', ko: 'CROSS TECH & EDU CO., LTD');
}

// ---------------------------------------------------------------------------
// Blog (this site's own blog at /blog; posts live in content/blog/)
// ---------------------------------------------------------------------------

abstract final class BlogText {
  static const L kicker = (en: 'Blog', vi: 'Blog', ja: 'ブログ', ko: '블로그');
  static const L title = (
    en: 'Notes from building our apps',
    vi: 'Ghi chép từ quá trình xây dựng sản phẩm',
    ja: 'アプリ開発の現場から',
    ko: '앱을 만들며 배운 것들',
  );
  static const L lead = (
    en: 'What our Hanoi team learns while building learning apps such as '
        'Kigo English, and the software we ship for clients.',
    vi: 'Những điều đội ngũ Hà Nội học được khi xây dựng ứng dụng học tập như '
        'Kigo English và phần mềm cho khách hàng.',
    ja: 'Kigo Englishなどの学習アプリや、お客様向けのソフトウェアを開発する中で'
        'ハノイのチームが学んだことを紹介します。',
    ko: 'Kigo English 같은 학습 앱과 고객용 소프트웨어를 만들며 하노이 팀이 배운 '
        '것들을 소개합니다.',
  );
  static const L listTitle = (en: 'Latest articles', vi: 'Bài viết mới nhất', ja: '最新の記事', ko: '최신 글');
  static const L empty = (
    en: 'The first articles are on their way. Check back soon.',
    vi: 'Những bài viết đầu tiên sắp ra mắt. Hãy quay lại sau nhé.',
    ja: '最初の記事を準備中です。もうしばらくお待ちください。',
    ko: '첫 글을 준비하고 있습니다. 곧 다시 찾아 주세요.',
  );
  static const L inEnglish = (
    en: 'Articles are in English.',
    vi: 'Các bài viết hiện bằng tiếng Anh.',
    ja: '記事は現在英語のみです。',
    ko: '현재 글은 영어로만 제공됩니다.',
  );
  static const L readMore = (en: 'Read article', vi: 'Đọc bài viết', ja: '記事を読む', ko: '글 읽기');
  static const L related = (
    en: 'Read next',
    vi: 'Đọc tiếp',
    ja: 'あわせて読みたい',
    ko: '함께 읽으면 좋은 글',
  );
  static const L back = (en: 'All articles', vi: 'Tất cả bài viết', ja: '記事一覧', ko: '전체 글');
  static const L by = (en: 'By', vi: 'Tác giả:', ja: '著者：', ko: '글쓴이:');
  static const L ctaTitle = (
    en: 'Building a learning app or a product for your business?',
    vi: 'Bạn đang xây dựng ứng dụng học tập hay sản phẩm cho doanh nghiệp?',
    ja: '学習アプリや自社サービスの開発をお考えですか？',
    ko: '학습 앱이나 비즈니스용 제품을 만들고 계신가요?',
  );
}

/// [iso] (`YYYY-MM-DD`) written the usual way for [lang].
String formatDate(String iso, String lang) {
  final d = DateTime.parse(iso);
  const months = [
    'January', 'February', 'March', 'April', 'May', 'June', 'July', //
    'August', 'September', 'October', 'November', 'December',
  ];
  String two(int n) => n.toString().padLeft(2, '0');
  return switch (lang) {
    'vi' => '${two(d.day)}/${two(d.month)}/${d.year}',
    'ja' => '${d.year}年${d.month}月${d.day}日',
    'ko' => '${d.year}년 ${d.month}월 ${d.day}일',
    _ => '${d.day} ${months[d.month - 1]} ${d.year}',
  };
}
