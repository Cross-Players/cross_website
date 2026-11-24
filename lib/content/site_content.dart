/// Copy for the Home and About pages, in English and Vietnamese.
///
/// Kept in Dart rather than lib/locales/translations.csv, because that CSV is
/// overwritten from Google Sheets by `dart run bin/fetch_translations.dart`.
/// Japanese and Korean readers get the English text.
///
/// The server always renders English, so the English strings are the ones
/// search engines index: keep them specific and keyword-bearing.
library;

import 'package:cross_website/constants/blog_links.dart';

/// One string in both languages.
typedef L = ({String en, String vi});

String tx(L text, String lang) => lang == 'vi' ? text.vi : text.en;

/// The site's languages with their own URLs: English at the root, Vietnamese
/// under /vi.
const siteLangs = ['en', 'vi'];

/// [path] (an English path such as `/`, `/about` or `/#services`) in [lang].
String localPath(String path, String lang) {
  if (lang != 'vi') return path;
  if (path == '/') return '/vi';
  if (path.startsWith('/#')) return '/vi${path.substring(1)}';
  return '/vi$path';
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
  );
  static const L address = (
    en: 'No. 24 - K7, Ciputra Urban Area, Phu Thuong Ward, Tay Ho, Hanoi, '
        'Vietnam',
    vi: 'Số 24 - K7, Khu đô thị Ciputra, Phường Phú Thượng, Tây Hồ, Hà Nội',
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
  static const L about = (en: 'About', vi: 'Về chúng tôi');
  static const L services = (en: 'Services', vi: 'Dịch vụ');
  static const L work = (en: 'Work', vi: 'Dự án');
  static const L learn = (en: 'Learn', vi: 'Học cùng Cross');
  static const L blog = (en: 'Blog', vi: 'Blog');
  static const L contact = (en: 'Get a quote', vi: 'Nhận báo giá');
  static const L menu = (en: 'Menu', vi: 'Menu');
  static const L language = (en: 'Language', vi: 'Ngôn ngữ');
  static const L home = (en: 'Cross Tech Edu home', vi: 'Trang chủ Cross Tech Edu');
  static const L skip = (en: 'Skip to content', vi: 'Bỏ qua tới nội dung');
}

// ---------------------------------------------------------------------------
// Home
// ---------------------------------------------------------------------------

abstract final class HeroText {
  static const L kicker = (
    en: 'Software company and EdTech studio in Hanoi, Vietnam',
    vi: 'Công ty phần mềm và studio EdTech tại Hà Nội',
  );
  static const L title = (
    en: 'Where technology crosses education.',
    vi: 'Nơi công nghệ giao với giáo dục.',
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
  );
  static const L primary = (en: 'Start a project', vi: 'Bắt đầu dự án');
  static const L secondary = (en: 'See our work', vi: 'Xem dự án');
  static const L techLabel = (en: 'Technology', vi: 'Công nghệ');
  static const L techBody = (
    en: 'Web, mobile, backend, cloud and AI',
    vi: 'Web, mobile, backend, cloud và AI',
  );
  static const L eduLabel = (en: 'Education', vi: 'Giáo dục');
  static const L eduBody = (
    en: 'Learning apps and AI guides',
    vi: 'Ứng dụng học tập và hướng dẫn AI',
  );
}

typedef Fact = ({String value, L label});

const heroFacts = <Fact>[
  (value: '2 weeks', label: (en: 'to your first working build', vi: 'để có bản chạy đầu tiên')),
  (value: '12 months', label: (en: 'code warranty after handover', vi: 'bảo hành code sau bàn giao')),
  (value: '600', label: (en: 'theory questions in our GPLX learning app', vi: 'câu lý thuyết trong app học GPLX')),
  (value: '15 days', label: (en: 'notice to cancel, no lock-in', vi: 'báo trước để dừng, không ràng buộc')),
];

abstract final class ClientsText {
  static const L title = (
    en: 'Teams that build with us',
    vi: 'Đối tác làm việc cùng chúng tôi',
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
  );
  static const L intro = (
    en: 'Most software fails after launch because nobody learns to use it. '
        'We design the product and the learning around it together.',
    vi: 'Nhiều phần mềm thất bại sau khi ra mắt vì không ai học cách dùng. '
        'Chúng tôi thiết kế sản phẩm và cách học đi kèm cùng một lúc.',
  );
  static const L techTitle = (en: 'We build', vi: 'Chúng tôi xây dựng');
  static const techItems = <L>[
    (en: 'Custom web apps, dashboards and company sites', vi: 'Web app, dashboard và website doanh nghiệp'),
    (en: 'iOS and Android apps from one Flutter codebase', vi: 'App iOS và Android từ một codebase Flutter'),
    (en: 'APIs, cloud infrastructure and CI/CD', vi: 'API, hạ tầng cloud và CI/CD'),
    (en: 'AI chatbots and RAG over your own documents', vi: 'Chatbot AI và RAG trên tài liệu nội bộ'),
  ];
  static const L eduTitle = (en: 'We teach', vi: 'Chúng tôi hướng dẫn');
  static const eduItems = <L>[
    (en: 'Learning apps, like GPLX for Vietnam driving theory', vi: 'Ứng dụng học tập, như GPLX ôn thi lý thuyết lái xe'),
    (en: 'Plain-language AI guides for small business owners', vi: 'Hướng dẫn AI dễ hiểu cho chủ doanh nghiệp nhỏ'),
    (en: 'Clear handover docs: source code, API docs and access', vi: 'Tài liệu bàn giao rõ ràng: mã nguồn, tài liệu API và quyền truy cập'),
    (en: 'Education clients and partners such as ITED', vi: 'Khách hàng và đối tác giáo dục như ITED'),
  ];
}

abstract final class ServicesText {
  static const L title = (
    en: 'Software development services',
    vi: 'Dịch vụ phát triển phần mềm',
  );
  static const L intro = (
    en: 'Hire one developer or a whole team. Each area has its own reviewers, '
        'so the person who writes your code is never the only one who checks it.',
    vi: 'Thuê một lập trình viên hoặc cả đội. Mỗi mảng có người review riêng, '
        'nên người viết code không bao giờ là người duy nhất kiểm tra nó.',
  );
}

typedef Service = ({L title, L body, String stack});

const services = <Service>[
  (
    title: (en: 'Web development', vi: 'Phát triển web'),
    body: (en: 'Company websites, portals and internal systems with roles and permissions.', vi: 'Website doanh nghiệp, cổng thông tin và hệ thống nội bộ nhiều vai trò.'),
    stack: 'Next.js · React · Laravel',
  ),
  (
    title: (en: 'Mobile apps', vi: 'Ứng dụng di động'),
    body: (en: 'One codebase for iOS and Android. We publish to both stores for you.', vi: 'Một codebase cho iOS và Android. Chúng tôi đưa app lên cả hai store.'),
    stack: 'Flutter · React Native',
  ),
  (
    title: (en: 'Backend and APIs', vi: 'Backend và API'),
    body: (en: 'REST and GraphQL services, delivered with API documentation.', vi: 'Dịch vụ REST và GraphQL, bàn giao kèm tài liệu API.'),
    stack: 'Node · Go · .NET · PostgreSQL',
  ),
  (
    title: (en: 'AI and data', vi: 'AI và dữ liệu'),
    body: (en: 'LLM features, retrieval over your internal data, pipelines and reporting.', vi: 'Tính năng LLM, truy xuất dữ liệu nội bộ, pipeline và báo cáo.'),
    stack: 'LLM · RAG · Python',
  ),
  (
    title: (en: 'EdTech platforms', vi: 'Nền tảng EdTech'),
    body: (en: 'Quiz engines, mock exams, progress tracking and content tools for learners.', vi: 'Hệ thống câu hỏi, thi thử, theo dõi tiến độ và công cụ nội dung cho người học.'),
    stack: 'Flutter · Firebase · Web',
  ),
  (
    title: (en: 'UI and UX design', vi: 'Thiết kế UI/UX'),
    body: (en: 'Design systems and clickable prototypes before the first line of code.', vi: 'Design system và prototype bấm thử trước khi viết dòng code đầu tiên.'),
    stack: 'Figma',
  ),
  (
    title: (en: 'QA and testing', vi: 'QA và kiểm thử'),
    body: (en: 'Manual and automated tests that must pass before code is merged.', vi: 'Kiểm thử thủ công và tự động, phải đạt trước khi merge code.'),
    stack: 'Automated · Manual',
  ),
  (
    title: (en: 'DevOps and cloud', vi: 'DevOps và cloud'),
    body: (en: 'CI/CD, monitoring and infrastructure cost reviews.', vi: 'CI/CD, giám sát và tối ưu chi phí hạ tầng.'),
    stack: 'AWS · GCP · Docker · Kubernetes',
  ),
  (
    title: (en: 'Dedicated team and support', vi: 'Đội riêng và bảo trì'),
    body: (en: 'Monthly developers in your time zone, with a 4-hour response time on production issues.', vi: 'Lập trình viên theo tháng làm theo múi giờ của bạn, phản hồi sự cố trong 4 giờ.'),
    stack: 'JST · KST · CET',
  ),
];

abstract final class WorkText {
  static const L title = (
    en: 'Products we helped build',
    vi: 'Sản phẩm chúng tôi đã tham gia',
  );
  static const L intro = (
    en: 'Apps in daily use in Vietnam, Japan and across Asia, built with our '
        'clients\' teams. Each one opens in its store or on the web.',
    vi: 'Các ứng dụng đang được dùng hằng ngày tại Việt Nam, Nhật Bản và châu Á. '
        'Mỗi thẻ mở ứng dụng trên store hoặc web.',
  );
  static const L open = (en: 'Open', vi: 'Mở');
  static const L newTab = (en: '(opens in a new tab)', vi: '(mở tab mới)');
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
    body: (en: 'Tickets, itineraries, digital maps and show times for Vietnam\'s largest theme parks.', vi: 'Vé, lịch trình, bản đồ số và giờ biểu diễn cho chuỗi công viên giải trí lớn nhất Việt Nam.'),
    market: (en: 'Vietnam · Travel', vi: 'Việt Nam · Du lịch'),
    url: 'https://play.google.com/store/apps/details?id=com.vinwonders.app',
  ),
  (
    name: 'GMO Rental DX for owners',
    client: 'GMO ReTech',
    cover: '/images/work/gmo-owner-cover.webp',
    body: (en: 'Rental owners in Japan chat with their manager, read monthly income reports and approve repairs.', vi: 'Chủ nhà cho thuê tại Nhật trao đổi với đơn vị quản lý, xem báo cáo thu nhập và duyệt sửa chữa.'),
    market: (en: 'Japan · Real estate', vi: 'Nhật Bản · Bất động sản'),
    url: 'https://play.google.com/store/apps/details?id=com.chintaidx.kanri.owner',
  ),
  (
    name: 'GMO Rental DX for residents',
    client: 'GMO ReTech',
    cover: '/images/work/gmo-resident-cover.webp',
    body: (en: 'Tenants message the management company, get notices and report repairs.', vi: 'Người thuê nhắn tin cho đơn vị quản lý, nhận thông báo và báo sửa chữa.'),
    market: (en: 'Japan · Real estate', vi: 'Nhật Bản · Bất động sản'),
    url: 'https://play.google.com/store/apps/details?id=com.chintaidx.kanri.resident',
  ),
  (
    name: 'EZ Rx',
    client: 'Zuellig Pharma',
    cover: '/images/work/ezrx-cover.webp',
    body: (en: 'B2B healthcare commerce: search, order, return and pay for pharmaceutical products.', vi: 'Thương mại điện tử B2B ngành dược: tìm, đặt, trả và thanh toán dược phẩm.'),
    market: (en: 'Asia · Healthcare', vi: 'Châu Á · Y tế'),
    url: 'https://play.google.com/store/apps/details?id=com.zuelligpharma.ezrxplus',
  ),
  (
    name: 'Prudential customer portal',
    client: 'Prudential Vietnam',
    cover: '/images/work/prudential-cover.webp',
    body: (en: 'Customers manage insurance policies and open an account online.', vi: 'Khách hàng quản lý hợp đồng bảo hiểm và tạo tài khoản trực tuyến.'),
    market: (en: 'Vietnam · Insurance', vi: 'Việt Nam · Bảo hiểm'),
    url: 'https://prukhachhang.prudential.com.vn/app/onboarding/welcome',
  ),
];

abstract final class LearnText {
  static const L title = (
    en: 'Learning products we built ourselves',
    vi: 'Sản phẩm học tập do chúng tôi tự xây dựng',
  );
  static const L intro = (
    en: 'The "Edu" in our name is not decoration. We design, build and run '
        'our own apps, and they teach us what works for real learners.',
    vi: 'Chữ "Edu" trong tên không phải để trang trí. Chúng tôi tự thiết kế, '
        'xây dựng và vận hành ứng dụng của mình, và học từ người dùng thật.',
  );
  static const L details = (en: 'Read more', vi: 'Xem chi tiết');
}

typedef OwnProduct = ({
  String name,
  String cover,
  L tagline,
  L body,
  L status,
  String url,
});

const ownProducts = <OwnProduct>[
  (
    name: 'GPLX',
    cover: '/images/products/gplx.webp',
    tagline: (en: 'Vietnam driving theory test prep', vi: 'Ôn thi lý thuyết lái xe'),
    body: (en: '600 questions across 15 licence classes, timed mock tests, road signs and memory tips. Free, with no ads.', vi: '600 câu hỏi cho 15 hạng bằng, thi thử tính giờ, biển báo và mẹo ghi nhớ. Miễn phí, không quảng cáo.'),
    status: (en: 'On the App Store', vi: 'Đã có trên App Store'),
    url: '$sisterSite/projects/gplx/',
  ),
  (
    name: 'FamHub',
    cover: '/images/products/famhub.webp',
    tagline: (en: 'Know your kids got there safely', vi: 'Biết con đã đến nơi an toàn'),
    body: (en: 'Alerts when a child reaches school or leaves home, live location when shared, and to-dos the family keeps together.', vi: 'Báo khi con đến trường hoặc rời nhà, vị trí trực tiếp khi con chia sẻ, và việc cần làm chung cả nhà.'),
    status: (en: 'On the App Store', vi: 'Đã có trên App Store'),
    url: '$sisterSite/projects/fam-hub/',
  ),
  (
    name: 'FaceFind',
    cover: '/images/products/facefind.webp',
    tagline: (en: 'Find event photos with a selfie', vi: 'Tìm ảnh sự kiện bằng selfie'),
    body: (en: 'Organisers share a QR code. Guests take a selfie and download only the photos they appear in, with nothing to install.', vi: 'Ban tổ chức chia sẻ mã QR. Khách chụp selfie và tải đúng ảnh có mình, không cần cài app.'),
    status: (en: 'Pilot', vi: 'Thử nghiệm'),
    url: '$sisterSite/projects/face-find/',
  ),
  (
    name: 'Plant Trees',
    cover: '/images/products/plant-trees.webp',
    tagline: (en: 'Care for a virtual tree', vi: 'Chăm một cái cây ảo'),
    body: (en: 'Water it, feed it and watch it grow through six stages, with nature sounds in the background.', vi: 'Tưới nước, bón phân và nhìn cây lớn qua sáu giai đoạn, kèm âm thanh thiên nhiên.'),
    status: (en: 'Coming soon', vi: 'Sắp ra mắt'),
    url: '$sisterSite/projects/plant-trees/',
  ),
];

abstract final class GuidesText {
  static const L title = (
    en: 'Free AI guides for small business',
    vi: 'Hướng dẫn AI miễn phí cho doanh nghiệp nhỏ',
  );
  static const L intro = (
    en: 'Step-by-step lessons our team writes for owners with no technical '
        'background. Published on the Cross Tech Edu blog.',
    vi: 'Bài hướng dẫn từng bước đội ngũ viết cho chủ doanh nghiệp không có '
        'nền tảng kỹ thuật. Đăng trên blog Cross Tech Edu.',
  );
  static const L all = (en: 'Read all guides', vi: 'Đọc tất cả bài viết');
}

abstract final class ProcessText {
  static const L title = (
    en: 'From first message to launch',
    vi: 'Từ tin nhắn đầu tiên đến khi ra mắt',
  );
}

typedef Step = ({L title, L body, L duration});

const processSteps = <Step>[
  (
    title: (en: 'Consult and quote', vi: 'Tư vấn và báo giá'),
    body: (en: 'You send requirements. We ask only what we need to fix the scope.', vi: 'Bạn gửi yêu cầu. Chúng tôi chỉ hỏi những gì cần để chốt phạm vi.'),
    duration: (en: '48 hours', vi: '48 giờ'),
  ),
  (
    title: (en: 'Scope and contract', vi: 'Phạm vi và hợp đồng'),
    body: (en: 'Features, milestones and payment terms in writing before work starts.', vi: 'Tính năng, mốc bàn giao và điều khoản thanh toán được ghi rõ trước khi bắt đầu.'),
    duration: (en: '3 days', vi: '3 ngày'),
  ),
  (
    title: (en: 'Two-week sprints', vi: 'Sprint 2 tuần'),
    body: (en: 'Every sprint ends with a working build on your staging server.', vi: 'Mỗi sprint kết thúc bằng một bản chạy được trên môi trường staging của bạn.'),
    duration: (en: 'Every 2 weeks', vi: 'Mỗi 2 tuần'),
  ),
  (
    title: (en: 'QA and handover', vi: 'QA và bàn giao'),
    body: (en: 'Regression tests, then source code, API docs and infrastructure access handed to you.', vi: 'Kiểm thử hồi quy, rồi bàn giao mã nguồn, tài liệu API và quyền truy cập hạ tầng.'),
    duration: (en: '1 week', vi: '1 tuần'),
  ),
  (
    title: (en: 'Warranty', vi: 'Bảo hành'),
    body: (en: 'Free bug fixes for 12 months. 24/7 operations is a separate plan.', vi: 'Sửa lỗi miễn phí 12 tháng. Vận hành 24/7 là gói riêng.'),
    duration: (en: '12 months', vi: '12 tháng'),
  ),
];

abstract final class PricingText {
  static const L title = (
    en: 'Published prices, no hidden tiers',
    vi: 'Giá công khai, không có gói ẩn',
  );
  static const L body = (
    en: 'Dedicated developers start at 300 USD per month, with PM and QA '
        'included from three developers. Fixed-price company websites start '
        'at 39 USD. A detailed quote arrives within 48 hours.',
    vi: 'Lập trình viên theo tháng từ 6 triệu đồng, miễn phí PM và QA từ 3 '
        'lập trình viên. Website giới thiệu trọn gói từ 999.000 đồng. Báo giá '
        'chi tiết trong 48 giờ.',
  );
  static const L cta = (en: 'See the full price list', vi: 'Xem bảng giá đầy đủ');
  static const L url = (
    en: '$sisterSite/en/pricing-sme/',
    vi: '$sisterSite/bang-gia/',
  );
}

typedef Faq = ({L q, L a});

const faqs = <Faq>[
  (
    q: (en: 'What does Cross Tech Edu do?', vi: 'Cross Tech Edu làm gì?'),
    a: (en: 'Cross Tech Edu is a software company in Hanoi, Vietnam. We build web apps, mobile apps, backends and AI tools for businesses and schools, and we make our own learning apps such as GPLX.', vi: 'Cross Tech Edu là công ty phần mềm tại Hà Nội. Chúng tôi xây dựng web app, mobile app, backend và công cụ AI cho doanh nghiệp, trường học, và tự phát triển ứng dụng học tập như GPLX.'),
  ),
  (
    q: (en: 'How much does it cost to hire a developer in Vietnam?', vi: 'Thuê lập trình viên tại Việt Nam giá bao nhiêu?'),
    a: (en: 'Our dedicated developers start at 300 USD per month for a junior, 600 USD for a mid-level and 1,200 USD for a senior developer, full time. PM and QA are included from three developers.', vi: 'Lập trình viên theo tháng của chúng tôi từ 6 triệu đồng/tháng cho junior, 16 triệu cho middle và 36 triệu cho senior, làm toàn thời gian. Miễn phí PM và QA từ 3 lập trình viên.'),
  ),
  (
    q: (en: 'Do you build education and e-learning software?', vi: 'Bạn có làm phần mềm giáo dục và e-learning không?'),
    a: (en: 'Yes. We build quiz and mock-exam engines, progress tracking and content tools. Our GPLX app, with 600 driving theory questions and timed tests, is one example we run ourselves.', vi: 'Có. Chúng tôi xây dựng hệ thống câu hỏi, thi thử, theo dõi tiến độ và công cụ nội dung. Ứng dụng GPLX với 600 câu lý thuyết và thi thử tính giờ là một ví dụ chúng tôi tự vận hành.'),
  ),
  (
    q: (en: 'How long until I see a working product?', vi: 'Bao lâu thì có sản phẩm chạy được?'),
    a: (en: 'You get a working build on your staging server at the end of the first two-week sprint, and a new one every sprint after that.', vi: 'Bạn nhận bản chạy được trên staging khi kết thúc sprint 2 tuần đầu tiên, và một bản mới sau mỗi sprint.'),
  ),
  (
    q: (en: 'Can I cancel the contract?', vi: 'Tôi có thể dừng hợp đồng không?'),
    a: (en: 'Yes. There is no minimum term. Give 15 days\' notice and we hand over everything built so far.', vi: 'Có. Không có thời hạn tối thiểu. Báo trước 15 ngày và chúng tôi bàn giao toàn bộ những gì đã làm.'),
  ),
  (
    q: (en: 'Which time zones do you work in?', vi: 'Các bạn làm việc theo múi giờ nào?'),
    a: (en: 'Our Hanoi team works overlapping hours with clients in Japan (JST), Korea (KST) and Europe (CET).', vi: 'Đội tại Hà Nội làm việc trùng giờ với khách hàng tại Nhật (JST), Hàn (KST) và châu Âu (CET).'),
  ),
];

abstract final class FaqText {
  static const L title = (en: 'Questions we hear often', vi: 'Câu hỏi thường gặp');
}

abstract final class ContactText {
  static const L title = (
    en: 'Tell us what you want to build.',
    vi: 'Cho chúng tôi biết bạn muốn xây dựng gì.',
  );
  static const L body = (
    en: 'Send a short description, your timeline and a rough budget. You will '
        'get a concrete scope and price within 48 hours, not a sales email.',
    vi: 'Gửi mô tả ngắn, thời gian mong muốn và ngân sách dự kiến. Bạn sẽ nhận '
        'phạm vi và giá cụ thể trong 48 giờ, không phải email bán hàng.',
  );
  static const L email = (en: 'Email us', vi: 'Gửi email');
  static const L call = (en: 'Call', vi: 'Gọi điện');
  static const L zalo = (en: 'Chat on Zalo', vi: 'Nhắn Zalo');
  static const L qrAlt = (en: 'Cross Tech Edu Zalo QR code', vi: 'Mã QR Zalo Cross Tech Edu');
  static const L hours = (
    en: 'Hanoi office · overlapping JST, KST and CET hours',
    vi: 'Văn phòng Hà Nội · làm việc trùng giờ JST, KST và CET',
  );
}

// ---------------------------------------------------------------------------
// About
// ---------------------------------------------------------------------------

abstract final class AboutText {
  static const L kicker = (en: 'About Cross Tech Edu', vi: 'Về Cross Tech Edu');
  static const L title = (
    en: 'A Hanoi team that builds software and helps people learn it.',
    vi: 'Đội ngũ Hà Nội xây dựng phần mềm và giúp mọi người học cách dùng nó.',
  );
  static const L lead = (
    en: 'CROSS TECH & EDU CO., LTD. started with one belief: technology only '
        'helps when people know how to use it. Today we are a software '
        'outsourcing team for clients in Vietnam, Japan, Korea and Europe, '
        'and an EdTech studio that builds its own learning apps.',
    vi: 'Công ty TNHH Công nghệ và Giáo dục Cross bắt đầu từ một niềm tin: công '
        'nghệ chỉ có ích khi con người biết cách dùng. Hôm nay chúng tôi là đội '
        'outsourcing phần mềm cho khách hàng tại Việt Nam, Nhật, Hàn, châu Âu và '
        'là studio EdTech tự phát triển ứng dụng học tập.',
  );
  static const L storyTitle = (en: 'What we do', vi: 'Chúng tôi làm gì');
  static const story = <L>[
    (
      en: 'On the technology side, we build web apps, mobile apps, backends '
          'and AI features for companies such as Vingroup, GMO ReTech, '
          'Zuellig Pharma and Prudential Vietnam, alongside partners Twendee '
          'Soft, JVB Corp, ITED, VFast Soft and Bfast VN.',
      vi: 'Về công nghệ, chúng tôi xây dựng web app, mobile app, backend và tính '
          'năng AI cho các doanh nghiệp như Vingroup, GMO ReTech, Zuellig Pharma '
          'và Prudential Việt Nam, cùng các đối tác Twendee Soft, JVB Corp, ITED, '
          'VFast Soft và Bfast VN.',
    ),
    (
      en: 'On the education side, we run our own learning products, such as '
          'the GPLX driving theory app, and publish free, plain-language AI '
          'guides for small business owners. We also train and supply IT '
          'talent for the industry.',
      vi: 'Về giáo dục, chúng tôi vận hành sản phẩm học tập của riêng mình như '
          'ứng dụng ôn thi GPLX, và xuất bản hướng dẫn AI miễn phí, dễ hiểu cho '
          'chủ doanh nghiệp nhỏ. Song song là đào tạo và cung ứng nhân lực IT.',
    ),
  ];
  static const L valuesTitle = (en: 'What guides us', vi: 'Điều định hướng chúng tôi');
  static const L vision = (en: 'Vision', vi: 'Tầm nhìn');
  static const L visionBody = (
    en: 'A bridge of knowledge, where technology opens the way to open, '
        'equal and creative education for every generation.',
    vi: 'Trở thành cầu nối tri thức, nơi công nghệ mở lối cho một nền giáo dục '
        'khai phóng, bình đẳng và sáng tạo cho mọi thế hệ.',
  );
  static const L mission = (en: 'Mission', vi: 'Sứ mệnh');
  static const L missionBody = (
    en: 'Apply modern technology to build complete, practical solutions that '
        'help learners, teachers and businesses grow their skills.',
    vi: 'Ứng dụng công nghệ hiện đại để mang giải pháp toàn diện, thiết thực '
        'giúp người học, giáo viên và doanh nghiệp phát triển kỹ năng.',
  );
  static const L philosophy = (en: 'Philosophy', vi: 'Triết lý');
  static const L philosophyBody = (
    en: 'Learners at the centre, technology as the tool, quality as the '
        'foundation. Technology does not replace people; it spreads what '
        'they know.',
    vi: 'Lấy người học làm trung tâm, công nghệ làm công cụ, chất lượng làm nền '
        'tảng. Công nghệ không thay thế con người, mà lan tỏa tri thức của họ.',
  );
  static const L teamTitle = (en: 'The people behind it', vi: 'Những người đứng sau');
  static const L promiseTitle = (en: 'What we promise every client', vi: 'Cam kết với mọi khách hàng');
  static const promises = <L>[
    (en: 'A working build every two weeks', vi: 'Bản chạy được sau mỗi 2 tuần'),
    (en: '12-month code warranty after handover', vi: 'Bảo hành code 12 tháng sau bàn giao'),
    (en: '4-hour response on production issues', vi: 'Phản hồi sự cố production trong 4 giờ'),
    (en: 'No minimum term, 15 days\' notice to stop', vi: 'Không ràng buộc thời hạn, báo trước 15 ngày'),
    (en: 'Source code and infrastructure are yours', vi: 'Mã nguồn và hạ tầng thuộc về bạn'),
  ];
}

typedef Member = ({String name, L role, L bio, String photo, String? site});

const team = <Member>[
  (
    name: 'Nguyen Quyen Anh (Brian)',
    role: (en: 'CEO and founder', vi: 'CEO và nhà sáng lập'),
    bio: (en: 'Advanced programme graduate of Hanoi University of Science and Technology. 10 years as a full-stack developer for multinational clients.', vi: 'Tốt nghiệp chương trình tiên tiến ĐH Bách khoa Hà Nội. 10 năm làm full-stack developer cho khách hàng đa quốc gia.'),
    photo: '/images/team/nguyen-quyen-anh.webp',
    site: 'https://boxingnguyen.github.io/',
  ),
  (
    name: 'Viet Tran',
    role: (en: 'CCO and co-founder', vi: 'CCO và đồng sáng lập'),
    bio: (en: 'Master of Public Policy, Fulbright University Vietnam. Leads business and investment strategy.', vi: 'Thạc sĩ Chính sách công, ĐH Fulbright Việt Nam. Phụ trách chiến lược kinh doanh và đầu tư.'),
    photo: '/images/team/viet-tran.webp',
    site: null,
  ),
  (
    name: 'Phung Quang Huy',
    role: (en: 'CTO', vi: 'Giám đốc công nghệ'),
    bio: (en: '12 years in web development and analytics.', vi: '12 năm kinh nghiệm phát triển web và phân tích dữ liệu.'),
    photo: '/images/team/phung-quang-huy.webp',
    site: null,
  ),
  (
    name: 'Tung Tran',
    role: (en: 'Full-stack developer', vi: 'Full-stack developer'),
    bio: (en: '3 years building web and mobile apps.', vi: '3 năm phát triển ứng dụng web và di động.'),
    photo: '/images/team/tung-tran.webp',
    site: null,
  ),
  (
    name: 'Le Viet Hung',
    role: (en: 'Mobile developer', vi: 'Mobile developer'),
    bio: (en: '2 years building web and mobile apps.', vi: '2 năm phát triển ứng dụng web và di động.'),
    photo: '/images/team/le-viet-hung.webp',
    site: null,
  ),
  (
    name: 'Bui Bao Phong',
    role: (en: 'Full-stack developer', vi: 'Full-stack developer'),
    bio: (en: '1 year building web and mobile apps.', vi: '1 năm phát triển ứng dụng web và di động.'),
    photo: '/images/team/bui-bao-phong.webp',
    site: null,
  ),
];

// ---------------------------------------------------------------------------
// Footer
// ---------------------------------------------------------------------------

abstract final class CookieText {
  static const L body = (
    en: 'We use a few cookies to remember your choices, like light or dark mode. No tracking.',
    vi: 'Chúng tôi dùng vài cookie để ghi nhớ lựa chọn của bạn, như chế độ sáng/tối. Không theo dõi.',
  );
  static const L more = (en: 'Privacy notice', vi: 'Thông báo quyền riêng tư');
  static const L accept = (en: 'Accept', vi: 'Đồng ý');
  static const L decline = (en: 'Decline', vi: 'Từ chối');
  static const L label = (en: 'Cookie notice', vi: 'Thông báo cookie');
}

abstract final class FooterText {
  static const L tagline = (
    en: 'Software and learning products, built in Hanoi.',
    vi: 'Phần mềm và sản phẩm học tập, xây dựng tại Hà Nội.',
  );
  static const L company = (en: 'Company', vi: 'Công ty');
  static const L explore = (en: 'Explore', vi: 'Khám phá');
  static const L contact = (en: 'Contact', vi: 'Liên hệ');
  static const L follow = (en: 'Follow', vi: 'Theo dõi');
  static const L pricing = (en: 'Pricing', vi: 'Bảng giá');
  static const L products = (en: 'Our products', vi: 'Sản phẩm của chúng tôi');
  static const L privacy = (en: 'Privacy', vi: 'Quyền riêng tư');
  static const L gplxPolicy = (en: 'GPLX privacy policy', vi: 'Chính sách bảo mật GPLX');
  static const L rights = (en: 'All rights reserved.', vi: 'Bảo lưu mọi quyền.');
  static const L legal = (en: 'CROSS TECH & EDU CO., LTD', vi: 'Công ty TNHH Công nghệ và Giáo dục Cross');
}
