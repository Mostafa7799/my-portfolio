import '../models/portfolio_models.dart';

const skills = [
  'Flutter',
  'Dart',
  'REST APIs',
  'Firebase',
  'State Management',
  'Unit Testing',
  'Clean Architecture',
  'SOLID / OOP',
  'Git / GitHub',
  'CI/CD',
  'Python',
  'Java SE',
  'Database Design',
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
    playStoreUrl: 'https://play.google.com/store/apps/details?id=com.alkhabbaz.system',
  ),
  ProjectItem(
    title: const LocalizedText(en: 'Future Academy', ar: 'فيوتشر أكاديمي'),
    description: const LocalizedText(
      en: 'Sports academy app with tailored interfaces for managers and captains, player data management, and training insights.',
      ar: 'تطبيق أكاديمية رياضية بواجهات مخصصة للمديرين والكابتن وإدارة بيانات اللاعبين.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — full feature ownership',
      ar: 'مطور Flutter — مسؤولية كاملة',
    ),
    impact: const LocalizedText(
      en: 'Streamlined academy management with role-based dashboards and subscription tracking.',
      ar: 'تبسيط إدارة الأكاديمية بلوحات تحكم حسب الدور ومتابعة الاشتراكات.',
    ),
    features: [
      _f('Role-based dashboards (manager / captain)', 'لوحات تحكم حسب الدور (مدير / كابتن)'),
      _f('Player data management', 'إدارة بيانات اللاعبين'),
      _f('Training insights', 'رؤى وتحليلات التدريب'),
      _f('Subscription tracking', 'متابعة الاشتراكات'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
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
      en: 'Added 10+ features including patient management, payments, and video/audio calls.',
      ar: 'إضافة 10+ ميزات تشمل إدارة المرضى والمدفوعات والاستشارات عبر الفيديو.',
    ),
    features: [
      _f('Patient management', 'إدارة المرضى'),
      _f('In-app payments', 'مدفوعات داخل التطبيق'),
      _f('Video & audio consultations (WebRTC)', 'استشارات فيديو وصوت (WebRTC)'),
      _f('10+ features delivered', 'أكثر من 10 ميزات مُنجزة'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'WebRTC'],
  ),
  ProjectItem(
    title: const LocalizedText(en: 'CLOTH IT', ar: 'كلوث إت'),
    description: const LocalizedText(
      en: 'Multi-vendor e-commerce platform with admin and vendor dashboards and scalable architecture.',
      ar: 'منصة تجارة إلكترونية متعددة البائعين مع لوحات تحكم للمسؤولين والبائعين.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — architecture & implementation',
      ar: 'مطور Flutter — البنية والتنفيذ',
    ),
    impact: const LocalizedText(
      en: 'Designed scalable multi-vendor architecture supporting admin and vendor role management.',
      ar: 'تصميم بنية متعددة البائعين قابلة للتوسع تدعم إدارة أدوار المسؤولين والبائعين.',
    ),
    features: [
      _f('Multi-vendor marketplace', 'سوق متعدد البائعين'),
      _f('Separate admin & vendor dashboards', 'لوحات منفصلة للمسؤول والبائع'),
      _f('Role & permission management', 'إدارة الأدوار والصلاحيات'),
      _f('Scalable architecture', 'بنية قابلة للتوسع'),
    ],
    techStack: const ['Flutter', 'Dart', 'REST APIs', 'Clean Architecture'],
  ),

  // ── Open-source case studies (GitHub) ────────────────────────────────────
  ProjectItem(
    category: ProjectCategory.openSource,
    year: '2024',
    title: const LocalizedText(en: 'Active eCommerce', ar: 'أكتيف إي-كوميرس'),
    description: const LocalizedText(
      en: 'Full-featured e-commerce app built on the Active eCommerce platform with a cleanly layered architecture.',
      ar: 'تطبيق تجارة إلكترونية متكامل مبني على منصة Active eCommerce ببنية طبقية نظيفة.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — full app',
      ar: 'مطور Flutter — تطبيق كامل',
    ),
    impact: const LocalizedText(
      en: 'Repository/service layered architecture with Provider state management and multi-language support.',
      ar: 'بنية طبقية (Repository/Service) مع إدارة حالة عبر Provider ودعم متعدد اللغات.',
    ),
    features: [
      _f('Product catalog with categories & search', 'كتالوج منتجات مع التصنيفات والبحث'),
      _f('Cart & full checkout flow', 'سلة وتدفق دفع كامل'),
      _f('Provider-based state management', 'إدارة الحالة عبر Provider'),
      _f('Repository / service layered architecture', 'بنية طبقية Repository / Service'),
      _f('Multi-language localization', 'دعم متعدد اللغات'),
      _f('Firebase integration', 'تكامل مع Firebase'),
    ],
    techStack: const ['Flutter', 'Dart', 'Provider', 'Firebase', 'REST APIs'],
    githubUrl: 'https://github.com/Mostafa7799/echo10th_app',
  ),
  ProjectItem(
    category: ProjectCategory.openSource,
    year: '2022',
    title: const LocalizedText(en: 'Grocery Store', ar: 'متجر البقالة'),
    description: const LocalizedText(
      en: 'Grocery ordering app paired with a dedicated web admin panel for catalog and order management.',
      ar: 'تطبيق طلب بقالة مع لوحة تحكم ويب مخصصة لإدارة الكتالوج والطلبات.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — mobile app + web admin',
      ar: 'مطور Flutter — تطبيق موبايل + لوحة ويب',
    ),
    impact: const LocalizedText(
      en: 'Two coordinated apps: a customer mobile store and a web admin dashboard sharing one backend.',
      ar: 'تطبيقان متكاملان: متجر موبايل للعملاء ولوحة تحكم ويب تشتركان في خلفية واحدة.',
    ),
    features: [
      _f('Customer mobile shopping app', 'تطبيق تسوق موبايل للعملاء'),
      _f('Web admin dashboard', 'لوحة تحكم ويب للمسؤول'),
      _f('Product & catalog administration', 'إدارة المنتجات والكتالوج'),
      _f('Order management', 'إدارة الطلبات'),
    ],
    techStack: const ['Flutter', 'Dart', 'Firebase', 'Web'],
    githubUrl: 'https://github.com/Mostafa7799/Grocery_store',
  ),
  ProjectItem(
    category: ProjectCategory.openSource,
    year: '2023',
    title: const LocalizedText(en: 'Spotaya', ar: 'سبوتايا'),
    description: const LocalizedText(
      en: 'Music streaming app with playlists, a full-screen player, and polished motion design.',
      ar: 'تطبيق بث موسيقي مع قوائم التشغيل ومشغّل بملء الشاشة وحركات متقنة.',
    ),
    role: const LocalizedText(
      en: 'Flutter Developer — solo project',
      ar: 'مطور Flutter — مشروع منفرد',
    ),
    impact: const LocalizedText(
      en: 'Rich media UI with custom animations and a smooth, responsive player experience.',
      ar: 'واجهة وسائط غنية بحركات مخصصة وتجربة مشغّل سلسة ومتجاوبة.',
    ),
    features: [
      _f('Playlists & music library', 'قوائم التشغيل ومكتبة الموسيقى'),
      _f('Full-screen player with controls', 'مشغّل بملء الشاشة مع أدوات التحكم'),
      _f('Custom animations & transitions', 'حركات وانتقالات مخصصة'),
      _f('Rich media-focused UI', 'واجهة غنية بالوسائط'),
    ],
    techStack: const ['Flutter', 'Dart', 'UI/UX', 'Animations'],
    githubUrl: 'https://github.com/Mostafa7799/spotaya',
  ),
];

const experiences = [
  ExperienceItem(
    company: 'ERPCloud.Systems',
    title: LocalizedText(
      en: 'Flutter Developer — Full Time',
      ar: 'مطور Flutter — دوام كامل',
    ),
    period: LocalizedText(en: 'Jun 2023 – Present', ar: 'يونيو ٢٠٢٣ – حتى الآن'),
    summary: LocalizedText(
      en: 'Developed and maintained production mobile apps in Flutter; shipped new features and improved UX. '
          'Managed end-to-end delivery from concept to store launch. Enhanced key applications such as '
          'NextApp, Alkhabbaz, and ClassA through data-driven feature updates and UX improvements. '
          'Ensured high code quality through unit testing, clean architecture, and continuous code review.',
      ar: 'تطوير وصيانة تطبيقات موبايل إنتاجية بـ Flutter وإطلاق ميزات جديدة وتحسين تجربة المستخدم. '
          'إدارة دورة التسليم الكاملة من الفكرة إلى المتجر. تطوير تطبيقات NextApp وAlkhabbaz وClassA. '
          'ضمان جودة الكود عبر الاختبارات الوحدوية والبنية النظيفة ومراجعة الكود المستمرة.',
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
      en: 'Built HR/attendance apps that automated workflows and improved employee efficiency. '
          'Developed POS solutions with intuitive UIs and reliable performance.',
      ar: 'بناء تطبيقات الحضور والموارد البشرية التي تؤتمت سير العمل وحسّنت كفاءة الموظفين. '
          'تطوير حلول نقاط البيع بواجهات سهلة الاستخدام وأداء موثوق.',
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
      en: 'Taught Dart fundamentals and Flutter framework to students; guided hands-on projects and debugging sessions.',
      ar: 'تدريس أساسيات Dart وإطار Flutter للطلاب مع توجيه مشاريع عملية وجلسات تصحيح الأخطاء.',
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
      en: 'Collaborated using Git/GitHub; built IoT and E-Commerce demo apps; strengthened teamwork and project ownership.',
      ar: 'العمل الجماعي باستخدام Git/GitHub وبناء تطبيقات IoT والتجارة الإلكترونية التجريبية.',
    ),
  ),
];

const socialLinks = {
  'github': 'https://github.com/Mostafa7799',
  'linkedin': 'https://www.linkedin.com/in/mostafa-mahmoud7',
  'email': 'mailto:mostafa.elmanuawey2@gmail.com',
};
