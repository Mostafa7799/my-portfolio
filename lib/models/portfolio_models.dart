import 'package:flutter/widgets.dart';

class LocalizedText {
  const LocalizedText({required this.en, required this.ar});

  final String en;
  final String ar;

  String of(Locale locale) => locale.languageCode == 'ar' ? ar : en;
}

/// High-level grouping used by the projects filter.
enum ProjectCategory { published, openSource }

class ProjectItem {
  const ProjectItem({
    required this.title,
    required this.description,
    required this.role,
    required this.impact,
    required this.techStack,
    this.features = const [],
    this.category = ProjectCategory.published,
    this.underDevelopment = false,
    this.year,
    this.githubUrl,
    this.demoUrl,
    this.appStoreUrl,
    this.playStoreUrl,
    this.imageUrl,
    this.assetIcon,
  });

  final LocalizedText title;
  final LocalizedText description;
  final LocalizedText role;
  final LocalizedText impact;
  final List<String> techStack;

  /// Key features / responsibilities shown in the case-study detail view.
  final List<LocalizedText> features;
  final ProjectCategory category;

  /// When true the project is flagged as work-in-progress in the UI.
  final bool underDevelopment;

  /// Optional year label shown on the card (e.g. '2024').
  final String? year;
  final String? githubUrl;
  final String? demoUrl;
  final String? appStoreUrl;
  final String? playStoreUrl;

  /// Optional override image URL. When null the app icon is fetched from
  /// the App Store (via iTunes API) or a branded placeholder is shown.
  final String? imageUrl;

  /// Bundled app-icon asset (e.g. 'assets/images/ecs.png'). Preferred over
  /// any network source so icons always render (offline / no CORS issues).
  final String? assetIcon;

  bool get isPublished => category == ProjectCategory.published;
}

class ExperienceItem {
  const ExperienceItem({
    required this.company,
    required this.title,
    required this.period,
    required this.summary,
  });

  final String company;
  final LocalizedText title;
  final LocalizedText period;
  final LocalizedText summary;
}
