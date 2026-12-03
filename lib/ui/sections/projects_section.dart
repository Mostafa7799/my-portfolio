import 'package:flutter/material.dart';

import '../../data/portfolio_data.dart';
import '../../l10n/app_localizations.dart';
import '../../models/portfolio_models.dart';
import '../../utils/app_icon_service.dart';
import '../../utils/link_utils.dart';
import '../theme/app_theme.dart';
import '../widgets/project_case_study.dart';
import '../widgets/section_wrapper.dart';
import '../widgets/section_title.dart';

enum _Filter { all, published, openSource }

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  _Filter _filter = _Filter.all;

  List<ProjectItem> get _visible {
    switch (_filter) {
      case _Filter.all:
        return projects;
      case _Filter.published:
        return projects
            .where((p) => p.isPublished && !p.underDevelopment)
            .toList();
      case _Filter.openSource:
        return projects
            .where((p) => p.category == ProjectCategory.openSource)
            .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width < 700
        ? 1
        : width < 1100
            ? 2
            : 3;
    final publishedCount =
        projects.where((p) => p.isPublished && !p.underDevelopment).length;
    final openCount =
        projects.where((p) => p.category == ProjectCategory.openSource).length;

    return SectionWrapper(
      background: Theme.of(context).colorScheme.surfaceContainerLowest,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title: l10n.t('projects_title')),
          const SizedBox(height: 10),
          Text(
            l10n.t('projects_subtitle'),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.65),
                ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _FilterChip(
                label: '${l10n.t('filter_all')} · ${projects.length}',
                selected: _filter == _Filter.all,
                onTap: () => setState(() => _filter = _Filter.all),
              ),
              _FilterChip(
                label: '${l10n.t('filter_published')} · $publishedCount',
                selected: _filter == _Filter.published,
                onTap: () => setState(() => _filter = _Filter.published),
              ),
              _FilterChip(
                label: '${l10n.t('filter_opensource')} · $openCount',
                selected: _filter == _Filter.openSource,
                onTap: () => setState(() => _filter = _Filter.openSource),
              ),
            ],
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _visible.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisExtent: 396,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
            ),
            itemBuilder: (context, index) =>
                _ProjectCard(project: _visible[index]),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? primary : primary.withOpacity(0.07),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
              color: selected ? primary : primary.withOpacity(0.25)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected
                ? Theme.of(context).colorScheme.onPrimary
                : primary,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.project});

  final ProjectItem project;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = context.l10n;
    final primary = Theme.of(context).colorScheme.primary;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => showProjectCaseStudy(context, widget.project),
        child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _hovered
                ? primary
                : Theme.of(context).dividerColor.withOpacity(0.6),
            width: _hovered ? 1.5 : 1,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: primary.withOpacity(0.18),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  )
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  )
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image / icon strip ──────────────────────────────────────
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              child: _AppImageBanner(project: widget.project, primary: primary),
            ),
            // ── Card body ───────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.project.title.of(locale),
                            style: Theme.of(context).textTheme.titleLarge,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (widget.project.year != null)
                          Text(
                            widget.project.year!,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.5),
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      widget.project.description.of(locale),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.7),
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.project.impact.of(locale),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: primary.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: widget.project.techStack
                          .take(4)
                          .map(
                            (tech) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: primary.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: primary.withOpacity(0.2)),
                              ),
                              child: Text(
                                tech,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const Spacer(),
                    // ── Store / source buttons ──────────────────────────
                    Row(
                      children: [
                        if (widget.project.appStoreUrl != null)
                          _StoreBadge(
                            label: l10n.t('project_app_store'),
                            icon: Icons.apple_rounded,
                            url: widget.project.appStoreUrl!,
                            color: primary,
                          ),
                        if (widget.project.playStoreUrl != null)
                          _StoreBadge(
                            label: l10n.t('project_play_store'),
                            icon: Icons.android_rounded,
                            url: widget.project.playStoreUrl!,
                            color: Theme.of(context).colorScheme.tertiary,
                          ),
                        if (widget.project.githubUrl != null)
                          _StoreBadge(
                            label: l10n.t('project_source'),
                            icon: Icons.code_rounded,
                            url: widget.project.githubUrl!,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        if (widget.project.demoUrl != null)
                          _StoreBadge(
                            label: l10n.t('project_demo'),
                            icon: Icons.open_in_new_rounded,
                            url: widget.project.demoUrl!,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        const Spacer(),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              l10n.t('view_details'),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: primary.withOpacity(_hovered ? 1 : 0.6),
                              ),
                            ),
                            const SizedBox(width: 3),
                            Icon(Icons.arrow_forward_rounded,
                                size: 14,
                                color: primary.withOpacity(_hovered ? 1 : 0.6)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}

/// Displays app artwork fetched from the iTunes API, with a branded fallback.
class _AppImageBanner extends StatefulWidget {
  const _AppImageBanner({required this.project, required this.primary});
  final ProjectItem project;
  final Color primary;

  @override
  State<_AppImageBanner> createState() => _AppImageBannerState();
}

class _AppImageBannerState extends State<_AppImageBanner> {
  static const bannerHeight = 128.0;

  String? _artworkUrl;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // Bundled asset or explicit image URL need no network lookup.
    if (widget.project.assetIcon != null || widget.project.imageUrl != null) {
      setState(() => _loading = false);
      return;
    }
    // Otherwise try the App Store artwork (iTunes) at runtime.
    if (widget.project.appStoreUrl != null) {
      final url = await fetchItunesArtwork(widget.project.appStoreUrl!);
      if (mounted) {
        setState(() {
          _artworkUrl = url;
          _loading = false;
        });
      }
    } else {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Blurred-cover background + centred sharp icon, shared by asset & network.
  Widget _iconBanner(ImageProvider provider) {
    return SizedBox(
      height: bannerHeight,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image(
            image: provider,
            fit: BoxFit.cover,
            color: Colors.black26,
            colorBlendMode: BlendMode.darken,
            errorBuilder: (_, __, ___) => _Placeholder(
                project: widget.project,
                primary: widget.primary,
                height: bannerHeight),
          ),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image(
                image: provider,
                width: 84,
                height: 84,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Icon(Icons.apps_rounded, size: 52, color: widget.primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 1. Bundled asset icon (preferred — always available).
    if (widget.project.assetIcon != null) {
      return _iconBanner(AssetImage(widget.project.assetIcon!));
    }
    // 2. Explicit override image URL.
    if (widget.project.imageUrl != null) {
      return _iconBanner(NetworkImage(widget.project.imageUrl!));
    }
    // 3. Still fetching App Store artwork.
    if (_loading) {
      return Container(
        height: bannerHeight,
        color: Theme.of(context).colorScheme.surfaceContainer,
        child: const Center(
          child: SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          ),
        ),
      );
    }
    // 4. Fetched artwork, or 5. branded monogram placeholder.
    if (_artworkUrl != null) {
      return _iconBanner(NetworkImage(_artworkUrl!));
    }
    return _Placeholder(
        project: widget.project, primary: widget.primary, height: bannerHeight);
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({
    required this.project,
    required this.primary,
    required this.height,
  });
  final ProjectItem project;
  final Color primary;
  final double height;

  @override
  Widget build(BuildContext context) {
    final initial = project.title.en.characters.isEmpty
        ? '?'
        : project.title.en.characters.first.toUpperCase();
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primary.withOpacity(0.18), primary.withOpacity(0.05)],
        ),
      ),
      child: Stack(
        children: [
          // Monogram icon tile
          Center(
            child: Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [primary, AppTheme.accentViolet],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: primary.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          if (project.underDevelopment)
            PositionedDirectional(
              top: 10,
              start: 10,
              child: _DevBadge(),
            ),
        ],
      ),
    );
  }
}

/// Small amber "Under Development" pill.
class _DevBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.accentAmber.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.construction_rounded, size: 13, color: Colors.white),
          const SizedBox(width: 5),
          Text(
            context.l10n.t('under_development'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreBadge extends StatelessWidget {
  const _StoreBadge({
    required this.label,
    required this.icon,
    required this.url,
    required this.color,
  });
  final String label;
  final IconData icon;
  final String url;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => openExternalLink(url),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: color.withOpacity(0.45)),
            borderRadius: BorderRadius.circular(8),
            color: color.withOpacity(0.07),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
