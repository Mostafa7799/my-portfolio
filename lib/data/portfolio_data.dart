import '../models/portfolio_models.dart';

const skills = [
  'Flutter',
  'Dart',
  'BLoC / Cubit',
  'Riverpod',
  'Provider',
  'Clean Architecture',
  'SOLID / OOP',
  'GetIt (DI)',
  'REST APIs',
  'Dio',
  'Firebase',
  'Maps & Geofencing',
  'WebRTC',
  'Bluetooth Printing',
  'Payment Gateways',
  'Hive / SQLite',
  'Localization (l10n / RTL)',
  'Unit Testing',
  'CI/CD (Codemagic / GitHub Actions)',
  'Git / GitHub',
  'Python',
  'Java SE',
];

// Small helper aliases to keep the feature lists below readable.
LocalizedText _f(String en, String ar) => LocalizedText(en: en, ar: ar);

final projects = <ProjectItem>[
  ProjectItem(
    title: const LocalizedText(en: 'Next App', ar: 'نكست آب'),
    description: const LocalizedText(
      en: 'Mobile version of ERPNext enabling seamless access to ERP functionalities on the go.',
      ar: 'نسخة موبايل من ERPNext تُتيح الوصول إلى وظائف النظام بسهولة من أي مكان.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end feature ownership',
      ar: 'مطور Flutter — مسؤولية كاملة عن الميزات',
    ),
    impact: const LocalizedText(
      en: 'Implemented real-time inventory, customer insights, and sales tracking; improved UI and app stability.',
      ar: 'تنفيذ المخزون الفوري وتحليلات العملاء ومتابعة المبيعات، مع تحسين الواجهة والاستقرار.',
    ),
    features: [
      _f('Real-time inventory management', 'إدارة المخزون في الوقت الفعلي'),
      _f('Customer insights & analytics', 'تحليلات ورؤى العملاء'),
      _f('Sales tracking dashboards', 'لوحات متابعة المبيعات'),
      _f('Full ERP module access on mobile', 'الوصول الكامل لوحدات ERP على الموبايل'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
    assetIcon: 'assets/images/nextapp.png',
    appStoreUrl: 'https://apps.apple.com/us/app/nextapp-ecs/id6449401732',
    playStoreUrl: 'https://play.google.com/store/apps/details?id=mobi.nextapp.next_app',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'ECS', ar: 'ECS'),
    description: const LocalizedText(
      en: 'ERPCloud.Systems\' internal ERP app that simplifies employee operations and HR management.',
      ar: 'تطبيق ERP الداخلي لشركة ERPCloud.Systems لتبسيط عمليات الموظفين وإدارة الموارد البشرية.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — full feature ownership',
      ar: 'مطور Flutter — مسؤولية كاملة عن الميزات',
    ),
    impact: const LocalizedText(
      en: 'Implemented task management, attendance logging, and automated timesheet tracking with admin dashboards.',
      ar: 'تنفيذ إدارة المهام وتسجيل الحضور وتتبع ساعات العمل آلياً مع لوحات تحكم للمديرين.',
    ),
    features: [
      _f('Task management & assignment', 'إدارة وإسناد المهام'),
      _f('Attendance logging', 'تسجيل الحضور والانصراف'),
      _f('Automated timesheet tracking', 'تتبع ساعات العمل آلياً'),
      _f('Admin dashboards', 'لوحات تحكم للمديرين'),
    ],
    techStack: const ['Flutter', 'Dart', 'Firebase', 'REST APIs'],
    assetIcon: 'assets/images/ecs.png',
    appStoreUrl: 'https://apps.apple.com/us/app/ecs/id6740812589',
    playStoreUrl: 'https://play.google.com/store/apps/details?id=com.erpcloud.systems.app',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'TRENDY Store', ar: 'ترندي ستور'),
    description: const LocalizedText(
      en: 'Fashion aggregator that syncs listings from 100+ brands with integrated order and shipping modules.',
      ar: 'تطبيق تسوق يجمع منتجات من 100+ علامة تجارية مع وحدات الطلبات والشحن.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — full feature ownership',
      ar: 'مطور Flutter — مسؤولية كاملة',
    ),
    impact: const LocalizedText(
      en: 'Aggregates products from 100+ fashion brands; seamless multi-brand checkout experience.',
      ar: 'تجميع منتجات من 100+ علامة تجارية وتجربة دفع متكاملة.',
    ),
    features: [
      _f('Aggregates 100+ fashion brands', 'تجميع أكثر من 100 علامة تجارية'),
      _f('Unified multi-brand checkout', 'دفع موحّد متعدد العلامات'),
      _f('Order management', 'إدارة الطلبات'),
      _f('Integrated shipping modules', 'وحدات شحن متكاملة'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
    assetIcon: 'assets/images/trendy.png',
    appStoreUrl: 'https://apps.apple.com/us/app/treandy/id6745932547',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'Khadamati (خدماتي)', ar: 'خدماتي'),
    description: const LocalizedText(
      en: 'HR/attendance app for The Equestrian Authority of Saudi Arabia with live tracking and geofencing.',
      ar: 'تطبيق حضور وانصراف لهيئة الفروسية السعودية مع التتبع الحي والسياج الجغرافي.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'Automated attendance for field staff via live GPS tracking and geofencing.',
      ar: 'أتمتة تسجيل الحضور للموظفين الميدانيين عبر GPS والسياج الجغرافي.',
    ),
    features: [
      _f('Live GPS attendance tracking', 'تتبع الحضور المباشر عبر GPS'),
      _f('Geofencing for field zones', 'سياج جغرافي لمناطق العمل الميدانية'),
      _f('Automated check-in / check-out', 'تسجيل دخول وخروج آلي'),
      _f('HR workflow automation', 'أتمتة سير عمل الموارد البشرية'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Maps', 'Geofencing'],
    assetIcon: 'assets/images/khadamati.png',
    appStoreUrl: 'https://apps.apple.com/us/app/%D8%AE%D8%AF%D9%85%D8%A7%D8%AA%D9%8A-%D9%87%D9%8A%D8%A6%D8%A9-%D8%A7%D9%84%D9%81%D8%B1%D9%88%D8%B3%D9%8A%D8%A9/id6741025115',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'Pure Power', ar: 'بيور باور'),
    description: const LocalizedText(
      en: 'CRM for managing maintenance visits with scheduling, progress tracking, and automated reports.',
      ar: 'نظام CRM لإدارة زيارات الصيانة مع الجدولة ومتابعة التقدم والتقارير الآلية.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'Streamlined maintenance workflows and automated report generation for field teams.',
      ar: 'تبسيط سير عمل الصيانة وإنشاء التقارير آلياً للفرق الميدانية.',
    ),
    features: [
      _f('Maintenance visit scheduling', 'جدولة زيارات الصيانة'),
      _f('Progress tracking', 'متابعة تقدم العمل'),
      _f('Automated report generation', 'إنشاء التقارير آلياً'),
      _f('Field-team CRM', 'نظام CRM للفرق الميدانية'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
    assetIcon: 'assets/images/purepower.png',
    appStoreUrl: 'https://apps.apple.com/us/app/pure-power/id6752708303',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'Shari', ar: 'شاري'),
    description: const LocalizedText(
      en: 'Loan management app with categorized records, reminders, and secure sharing.',
      ar: 'تطبيق إدارة القروض مع السجلات المصنفة والتذكيرات والمشاركة الآمنة.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — sole developer',
      ar: 'مطور Flutter — مطور منفرد',
    ),
    impact: const LocalizedText(
      en: 'Organized loan tracking with automated reminders and secure peer sharing.',
      ar: 'تنظيم متابعة القروض مع تذكيرات آلية ومشاركة آمنة.',
    ),
    features: [
      _f('Categorized loan records', 'سجلات قروض مصنّفة'),
      _f('Automated reminders', 'تذكيرات آلية'),
      _f('Secure peer sharing', 'مشاركة آمنة بين المستخدمين'),
    ],
    techStack: const ['Flutter', 'Dart', 'Firebase'],
    assetIcon: 'assets/images/shari.png',
    playStoreUrl: 'https://play.google.com/store/apps/details?id=com.soultech.shari',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'EAT', ar: 'EAT'),
    description: const LocalizedText(
      en: 'E-commerce app with guest mode, offline cart, and streamlined checkout experience.',
      ar: 'تطبيق تجارة إلكترونية مع وضع الضيف وسلة الشراء بدون إنترنت وتجربة دفع سلسة.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'Enabled guest checkout and offline cart to reduce friction and increase conversions.',
      ar: 'تفعيل الدفع كضيف والسلة بدون إنترنت لتقليل الاحتكاك وزيادة التحويلات.',
    ),
    features: [
      _f('Guest checkout mode', 'وضع الدفع كضيف'),
      _f('Offline shopping cart', 'سلة تسوق بدون إنترنت'),
      _f('Streamlined checkout flow', 'تدفق دفع مبسّط'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs'],
    assetIcon: 'assets/images/eat.png',
    appStoreUrl: 'https://apps.apple.com/us/app/e-a-t/id6642673181',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'Alkhabbaz', ar: 'الخباز'),
    description: const LocalizedText(
      en: 'Sales app with real-time stock validation and Bluetooth invoice printing.',
      ar: 'تطبيق مبيعات مع التحقق الفوري من المخزون وطباعة الفواتير عبر البلوتوث.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — feature enhancement',
      ar: 'مطور Flutter — تطوير الميزات',
    ),
    impact: const LocalizedText(
      en: 'Improved daily sales operations with stock validation and in-field invoice printing.',
      ar: 'تحسين عمليات البيع اليومية بالتحقق من المخزون وطباعة الفواتير ميدانياً.',
    ),
    features: [
      _f('Real-time stock validation', 'التحقق الفوري من المخزون'),
      _f('Bluetooth invoice printing', 'طباعة الفواتير عبر البلوتوث'),
      _f('Optimized daily sales flow', 'تحسين تدفق المبيعات اليومي'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Bluetooth'],
    assetIcon: 'assets/images/alkhabbaz.png',
    playStoreUrl: 'https://play.google.com/store/apps/details?id=com.alkhabbaz.system',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'Asen', ar: 'آسن'),
    description: const LocalizedText(
      en: 'Medical platform with patient management, payments, and video/audio consultation calls.',
      ar: 'منصة طبية مع إدارة المرضى والمدفوعات ومكالمات الاستشارة بالفيديو والصوت.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — feature additions',
      ar: 'مطور Flutter — إضافة ميزات',
    ),
    impact: const LocalizedText(
      en: 'Implemented 10+ features including patient management, X-ray uploads, payment gateway integration, and WebRTC calls.',
      ar: 'تنفيذ 10+ ميزات تشمل إدارة المرضى ورفع الأشعة وبوابة الدفع ومكالمات WebRTC.',
    ),
    features: [
      _f('Patient management & X-ray/report uploads', 'إدارة المرضى ورفع الأشعة والتقارير'),
      _f('In-app payment gateway integration', 'تكامل بوابات الدفع داخل التطبيق'),
      _f('Video & audio consultations (WebRTC)', 'استشارات فيديو وصوت (WebRTC)'),
      _f('10+ features delivered', 'أكثر من 10 ميزات مُنجزة'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'WebRTC'],
    githubUrl: 'https://github.com/Mostafa7799/Asen',
  ),
  ProjectItem(
    year: '2025',
    title: const LocalizedText(en: 'Elsherbiny Brothers', ar: 'الشربيني براذرز'),
    description: const LocalizedText(
      en: 'Shopping app for Elsherbiny Brothers, a premium lighting retailer trusted for over 40 years.',
      ar: 'تطبيق تسوق لشركة الشربيني براذرز، متخصصة في حلول الإضاءة الفاخرة منذ أكثر من 40 عاماً.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'Delivered a browsing and shopping experience for a 40+ year lighting retail brand.',
      ar: 'تقديم تجربة تصفح وتسوق لعلامة تجارية للإضاءة عمرها أكثر من 40 عاماً.',
    ),
    features: [
      _f('Product catalog & browsing', 'كتالوج المنتجات والتصفح'),
      _f('Shopping cart & checkout', 'سلة التسوق والدفع'),
      _f('Brand-focused shopping experience', 'تجربة تسوق مخصصة للعلامة التجارية'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs'],
    assetIcon: 'assets/images/elsherbiny.png',
    appStoreUrl: 'https://apps.apple.com/us/app/elsherbiny-brothers/id6752607185',
  ),
  ProjectItem(
    year: '2025',
    title: const LocalizedText(en: 'MyDEFI', ar: 'ماي ديفي'),
    description: const LocalizedText(
      en: 'HR self-service app giving employees instant access to payslips, leave requests, attendance, and salary advances.',
      ar: 'تطبيق موارد بشرية ذاتي الخدمة يمنح الموظفين وصولاً فورياً لكشوف المرتبات وطلبات الإجازات والحضور والسلف.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'Gave employees anytime, anywhere access to everything HR-related.',
      ar: 'منح الموظفين وصولاً في أي وقت ومن أي مكان لكل ما يخص الموارد البشرية.',
    ),
    features: [
      _f('Payslip access', 'الوصول لكشوف المرتبات'),
      _f('Leave requests', 'طلبات الإجازات'),
      _f('Attendance tracking', 'تتبع الحضور'),
      _f('Salary advance requests', 'طلبات السلف'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
    assetIcon: 'assets/images/mydefi.png',
    appStoreUrl: 'https://apps.apple.com/us/app/mydefi/id6776258603',
  ),
  ProjectItem(
    year: '2025',
    title: const LocalizedText(en: 'Eldossary', ar: 'الدوسري'),
    description: const LocalizedText(
      en: 'White-label business app built for Eldossary, a private company in Saudi Arabia.',
      ar: 'تطبيق أعمال مخصص لشركة الدوسري، شركة خاصة في المملكة العربية السعودية.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'Delivered a tailored business app on a proven internal ERP platform.',
      ar: 'تقديم تطبيق أعمال مخصص مبني على منصة ERP داخلية مثبتة الجودة.',
    ),
    features: [
      _f('White-label branding on a shared ERP core', 'واجهة مخصصة بالعلامة التجارية على نواة ERP مشتركة'),
      _f('Task & attendance management', 'إدارة المهام والحضور'),
      _f('Admin dashboards', 'لوحات تحكم للمديرين'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
    assetIcon: 'assets/images/eldossary.png',
    playStoreUrl: 'https://play.google.com/store/apps/details?id=ecs.nextapp.eldossary',
  ),

  // ── Open source ──────────────────────────────────────────────────────────
  ProjectItem(
    year: '2026',
    category: ProjectCategory.openSource,
    title: const LocalizedText(en: 'My Portfolio (Flutter Web)', ar: 'معرض أعمالي (Flutter Web)'),
    description: const LocalizedText(
      en: 'Bilingual (EN/AR) responsive Flutter Web portfolio with RTL layout, dark/light themes, and CI/CD deployment to GitHub Pages.',
      ar: 'معرض أعمال ثنائي اللغة (عربي/إنجليزي) مبني بـ Flutter Web مع دعم RTL والوضع الداكن والفاتح والنشر التلقائي عبر GitHub Pages.',
    ),
    role: const LocalizedText(
      en: 'Author & Maintainer',
      ar: 'المؤلف والمطور',
    ),
    impact: const LocalizedText(
      en: 'Open-source Flutter Web showcase with automated GitHub Actions build and widget smoke tests.',
      ar: 'مشروع مفتوح المصدر بـ Flutter Web مع بناء تلقائي عبر GitHub Actions واختبارات واجهة.',
    ),
    features: [
      _f('Bilingual EN/AR localization with RTL support', 'دعم اللغتين العربية والإنجليزية واتجاه RTL'),
      _f('Responsive grid & dark/light theming', 'تصميم متجاوب ووضع داكن/فاتح'),
      _f('Automated GitHub Actions CI/CD to GitHub Pages', 'نشر تلقائي عبر GitHub Actions إلى GitHub Pages'),
    ],
    techStack: const ['Flutter Web', 'Dart', 'Localization', 'GitHub Actions'],
    githubUrl: 'https://github.com/Mostafa7799/my-portfolio',
    demoUrl: 'https://mostafa7799.github.io/my-portfolio/',
  ),

  // ── Under development ────────────────────────────────────────────────────
  ProjectItem(
    year: '2025',
    title: const LocalizedText(en: 'Albarka', ar: 'البركة'),
    description: const LocalizedText(
      en: 'Business management mobile app digitising day-to-day operations. Currently in active development.',
      ar: 'تطبيق موبايل لإدارة الأعمال ورقمنة العمليات اليومية. قيد التطوير حالياً.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'In progress — building core business modules and a clean, responsive mobile experience.',
      ar: 'قيد التنفيذ — بناء الوحدات الأساسية وتجربة موبايل نظيفة ومتجاوبة.',
    ),
    features: [
      _f('Core business module management', 'إدارة الوحدات الأساسية للأعمال'),
      _f('Responsive, mobile-first UI', 'واجهة متجاوبة مخصصة للموبايل'),
      _f('Role-based access', 'صلاحيات حسب الدور'),
    ],
    underDevelopment: true,
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
  ),
  ProjectItem(
    year: '2025',
    title: const LocalizedText(en: 'HSG', ar: 'HSG'),
    description: const LocalizedText(
      en: 'ERP / business management app streamlining core operations on mobile. Currently in active development.',
      ar: 'تطبيق ERP لإدارة الأعمال يبسّط العمليات الأساسية على الموبايل. قيد التطوير حالياً.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'In progress — building core business modules, workflows, and dashboards.',
      ar: 'قيد التنفيذ — بناء الوحدات الأساسية وسير العمل ولوحات التحكم.',
    ),
    features: [
      _f('ERP workflow automation', 'أتمتة سير عمل ERP'),
      _f('Operational dashboards', 'لوحات تحكم للعمليات'),
      _f('Streamlined core business operations', 'تبسيط العمليات الأساسية للأعمال'),
    ],
    underDevelopment: true,
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
  ),
  ProjectItem(
    year: '2025',
    title: const LocalizedText(en: 'Happy Home', ar: 'هابي هوم'),
    description: const LocalizedText(
      en: 'Home services / smart-home mobile app streamlining everyday household needs. Currently in active development.',
      ar: 'تطبيق خدمات منزلية يبسّط احتياجات المنزل اليومية. قيد التطوير حالياً.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — end-to-end delivery',
      ar: 'مطور Flutter — تسليم كامل',
    ),
    impact: const LocalizedText(
      en: 'In progress — building core features, booking flows, and a polished user experience.',
      ar: 'قيد التنفيذ — بناء الميزات الأساسية وتدفقات الحجز وتجربة مستخدم متقنة.',
    ),
    features: [
      _f('Home-service booking flows', 'تدفقات حجز الخدمات المنزلية'),
      _f('Smart-home service categories', 'فئات خدمات المنزل الذكي'),
      _f('Polished, streamlined UX', 'تجربة مستخدم متقنة ومبسطة'),
    ],
    underDevelopment: true,
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
  ),
];

const experiences = [
  ExperienceItem(
    company: 'ERPCloud.Systems',
    title: LocalizedText(
      en: 'Senior Flutter Developer / Mobile Team Lead — Full Time',
      ar: 'مطور Flutter أول / قائد فريق الموبايل — دوام كامل',
    ),
    period: LocalizedText(en: 'Jun 2023 – Present', ar: 'يونيو ٢٠٢٣ – حتى الآن'),
    summary: LocalizedText(
      en: 'Lead the mobile engineering team, establishing Clean Architecture standards, state management conventions, and PR review guidelines across multiple production apps. '
          'Architect a modular white-label ERP core powering flagship products including NextApp, Eldossary, Alkhabbaz, and ClassA, accelerating new client rollouts and reducing duplicated code. '
          'Own end-to-end delivery from technical design to store release, enforcing unit testing, performance profiling, and analytics-driven UX improvements. '
          'Mentor junior Flutter engineers and coordinate sprint planning to keep cross-app delivery predictable.',
      ar: 'قيادة فريق هندسة الموبايل وترسيخ معايير Clean Architecture وإدارة الحالة ومراجعة طلبات الدمج (PRs) عبر تطبيقات الإنتاج. '
          'تصميم نواة ERP معيارية قابلة لإعادة التخصيص (White-label) تشغّل تطبيقات رئيسية مثل NextApp و Eldossary و Alkhabbaz و ClassA مما سرّع إطلاق تطبيقات العملاء وقلّل تكرار الكود. '
          'إدارة دورة التسليم الكاملة من التصميم التقني حتى النشر على المتاجر مع الالتزام بالاختبارات الوحدوية وتحسين الأداء وتجربة المستخدم. '
          'توجيه مطوري Flutter المبتدئين وتنسيق تخطيط السبرنتات لضمان انتظام التسليم.',
    ),
  ),
  ExperienceItem(
    company: 'IMPACT',
    title: LocalizedText(
      en: 'Flutter Developer — Part Time',
      ar: 'مطور Flutter — دوام جزئي',
    ),
    period: LocalizedText(en: 'Oct 2024 – Present', ar: 'أكتوبر ٢٠٢٤ – حتى الآن'),
    summary: LocalizedText(
      en: 'Architect and build HR and attendance applications that automate workforce workflows, check-in tracking, and operational reporting. '
          'Develop reliable POS mobile solutions with responsive UIs and offline-resilient order handling for daily retail operations.',
      ar: 'تصميم وبناء تطبيقات الحضور والموارد البشرية لأتمتة سير العمل وتتبع الحضور والتقارير التشغيلية. '
          'تطوير حلول نقاط بيع (POS) موثوقة بواجهات متجاوبة ومعالجة طلبات مرنة حتى عند انقطاع الاتصال.',
    ),
  ),
  ExperienceItem(
    company: '3C',
    title: LocalizedText(
      en: 'Flutter Instructor',
      ar: 'مدرب Flutter',
    ),
    period: LocalizedText(en: 'Jun 2023 – Dec 2024', ar: 'يونيو ٢٠٢٣ – ديسمبر ٢٠٢٤'),
    summary: LocalizedText(
      en: 'Taught Dart fundamentals, OOP, and Flutter architecture; mentored students through hands-on production-style projects and live debugging sessions.',
      ar: 'تدريس أساسيات Dart والبرمجة كائنية التوجه وبنية Flutter، وتوجيه الطلاب في مشاريع عملية وجلسات تصحيح الأخطاء.',
    ),
  ),
  ExperienceItem(
    company: 'Techno Space',
    title: LocalizedText(
      en: 'Flutter Developer — Intern',
      ar: 'مطور Flutter — متدرب',
    ),
    period: LocalizedText(en: 'Jun 2022 – Dec 2022', ar: 'يونيو ٢٠٢٢ – ديسمبر ٢٠٢٢'),
    summary: LocalizedText(
      en: 'Collaborated via Git and GitHub to build IoT and e-commerce Flutter prototypes integrating REST APIs and real-time device controls.',
      ar: 'التعاون عبر Git و GitHub لبناء نماذج تطبيقات IoT والتجارة الإلكترونية بـ Flutter مع تكامل REST APIs والتحكم اللحظي بالأجهزة.',
    ),
  ),
];

const socialLinks = {
  'github': 'https://github.com/Mostafa7799',
  'linkedin': 'https://www.linkedin.com/in/mostafa-mahmoud7',
  'email': 'mailto:mostafa.elmanuawey2@gmail.com',
};
