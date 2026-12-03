import 'package:flutter/widgets.dart';

class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static const supportedLocales = [Locale('en'), Locale('ar')];

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const Map<String, Map<String, String>> _values = {
    'en': {
      'nav_home': 'Home',
      'nav_about': 'About',
      'nav_skills': 'Skills',
      'nav_projects': 'Projects',
      'nav_experience': 'Experience',
      'nav_contact': 'Contact',
      'hero_title': 'Senior Flutter Developer',
      'hero_greeting': "Hi, I'm",
      'hero_available': 'Available for opportunities',
      'hero_subtitle':
          'I architect, scale, and ship production iOS and Android apps with Flutter. 20+ production releases across the App Store, Google Play, and Huawei AppGallery — spanning ERP, fintech/HR, e-commerce, and field-service.',
      'projects_subtitle':
          'A selection of production mobile apps shipped to the App Store and Google Play — filter by status below.',
      'filter_all': 'All',
      'filter_published': 'Published',
      'filter_opensource': 'Open Source',
      'project_source': 'Source',
      'view_details': 'View details',
      'case_study_overview': 'Overview',
      'case_study_role': 'My Role',
      'case_study_features': 'Key Features',
      'case_study_impact': 'Impact',
      'case_study_tech': 'Tech Stack',
      'under_development': 'Under Development',
      'close': 'Close',
      'view_projects': 'View Projects',
      'view_cv': 'View CV',
      'download_cv': 'Download CV',
      'contact_me': 'Contact Me',
      'about_title': 'About Me',
      'about_summary':
          'Senior Flutter Developer with 4+ years of experience architecting, scaling, and shipping production mobile applications. Led end-to-end delivery of 20+ production releases across the App Store, Google Play, and Huawei AppGallery — driving Clean Architecture standards, modular white-label cores, CI/CD automation, and mobile team mentorship.',
      'skills_title': 'Skills',
      'projects_title': 'Projects',
      'experience_title': 'Experience',
      'contact_title': 'Contact',
      'contact_name': 'Name',
      'contact_email': 'Email',
      'contact_message': 'Message',
      'contact_send': 'Send Message',
      'contact_success': 'Message is ready to send. Integrate your backend/email API next.',
      'required_field': 'This field is required',
      'invalid_email': 'Please enter a valid email',
      'project_github': 'GitHub',
      'project_demo': 'Live Demo',
      'project_app_store': 'App Store',
      'project_play_store': 'Play Store',
      'footer_text': '© 2026 Mostafa Mahmoud. All rights reserved.',
      'social_github': 'GitHub',
      'social_linkedin': 'LinkedIn',
      'social_email': 'Email',
      'timeline_present': 'Present',
      'language_toggle': 'EN | AR',
      'theme_toggle': 'Theme',
      'hero_name': 'Mostafa Mahmoud',
      'stat_years': 'Years Experience',
      'stat_apps': 'Published Apps',
      'stat_projects': 'Projects',
      'skill_cat_mobile': 'Mobile',
      'skill_cat_backend': 'Backend / Tools',
      'skill_cat_tools': 'Best Practices',
      'find_me_on': 'Find me on',
    },
    'ar': {
      'nav_home': 'الرئيسية',
      'nav_about': 'نبذة',
      'nav_skills': 'المهارات',
      'nav_projects': 'المشاريع',
      'nav_experience': 'الخبرات',
      'nav_contact': 'تواصل',
      'hero_title': 'مطور Flutter أول',
      'hero_greeting': 'مرحباً، أنا',
      'hero_available': 'متاح للفرص الجديدة',
      'hero_subtitle':
          'أصمّم وأطوّر تطبيقات موبايل إنتاجية وقابلة للتوسع لنظامي iOS و Android باستخدام Flutter. أكثر من 20 إصداراً إنتاجياً على App Store و Google Play و Huawei AppGallery — في مجالات ERP والموارد البشرية والتجارة الإلكترونية والخدمات الميدانية.',
      'projects_subtitle':
          'مجموعة مختارة من تطبيقات الموبايل الإنتاجية المنشورة على App Store و Google Play — صنّف أدناه.',
      'filter_all': 'الكل',
      'filter_published': 'منشور',
      'filter_opensource': 'مفتوح المصدر',
      'project_source': 'الكود',
      'view_details': 'عرض التفاصيل',
      'case_study_overview': 'نظرة عامة',
      'case_study_role': 'دوري',
      'case_study_features': 'أهم الميزات',
      'case_study_impact': 'الأثر',
      'case_study_tech': 'التقنيات',
      'under_development': 'قيد التطوير',
      'close': 'إغلاق',
      'view_projects': 'عرض المشاريع',
      'view_cv': 'عرض السيرة الذاتية',
      'download_cv': 'تحميل السيرة الذاتية',
      'contact_me': 'تواصل معي',
      'about_title': 'نبذة عني',
      'about_summary':
          'مطور Flutter أول بخبرة تتجاوز 4 سنوات في تصميم وتطوير وإطلاق تطبيقات موبايل إنتاجية عالية الجودة. قدت التسليم الكامل لأكثر من 20 إصداراً إنتاجياً على App Store و Google Play و Huawei AppGallery، مع ترسيخ معايير Clean Architecture وبناء أنوية white-label معيارية وأتمتة CI/CD وتوجيه فرق الموبايل.',
      'skills_title': 'المهارات',
      'projects_title': 'المشاريع',
      'experience_title': 'الخبرات العملية',
      'contact_title': 'تواصل',
      'contact_name': 'الاسم',
      'contact_email': 'البريد الإلكتروني',
      'contact_message': 'الرسالة',
      'contact_send': 'إرسال الرسالة',
      'contact_success':
          'الرسالة جاهزة للإرسال. يمكنك ربط النموذج بخدمة بريد إلكتروني أو API.',
      'required_field': 'هذا الحقل مطلوب',
      'invalid_email': 'يرجى إدخال بريد إلكتروني صحيح',
      'project_github': 'جيت هب',
      'project_demo': 'عرض حي',
      'project_app_store': 'آب ستور',
      'project_play_store': 'بلاي ستور',
      'footer_text': '© ٢٠٢٦ مصطفى محمود. جميع الحقوق محفوظة.',
      'social_github': 'جيت هب',
      'social_linkedin': 'لينكدإن',
      'social_email': 'البريد',
      'timeline_present': 'حتى الآن',
      'language_toggle': 'AR | EN',
      'theme_toggle': 'المظهر',
      'hero_name': 'مصطفى محمود',
      'stat_years': 'سنوات خبرة',
      'stat_apps': 'تطبيقاً منشوراً',
      'stat_projects': 'مشروع',
      'skill_cat_mobile': 'موبايل',
      'skill_cat_backend': 'باك إند / أدوات',
      'skill_cat_tools': 'أفضل الممارسات',
      'find_me_on': 'تواصل معي على',
    }
  };

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  String t(String key) => _values[locale.languageCode]?[key] ?? key;

  bool get isArabic => locale.languageCode == 'ar';
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLocales
          .any((supportedLocale) => supportedLocale.languageCode == locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

extension LocalizationX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
