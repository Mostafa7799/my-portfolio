import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../models/portfolio_models.dart';
import '../../utils/link_utils.dart';
import '../theme/app_theme.dart';

/// Opens the case-study detail view for [project] as a centered dialog on
/// wide screens and a full-height sheet on narrow screens.
Future<void> showProjectCaseStudy(BuildContext context, ProjectItem project) {
  return showDialog<void>(
    context: context,
    barrierColor: Colors.black.withOpacity(0.55),
    builder: (context) => _CaseStudyDialog(project: project),
  );
}

class _CaseStudyDialog extends StatelessWidget {
  const _CaseStudyDialog({required this.project});
  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isCompact = size.width < 700;

    return Dialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: isCompact ? 12 : 40,
        vertical: isCompact ? 24 : 40,
      ),
      backgroundColor: Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 620,
          maxHeight: size.height * 0.86,
        ),
        child: _CaseStudyBody(project: project),
      ),
    );
  }
}

class _CaseStudyBody extends StatelessWidget {
  const _CaseStudyBody({required this.project});
  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final primary = scheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Header ──────────────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.fromLTRB(24, 22, 16, 22),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [primary, AppTheme.accentViolet],
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                clipBehavior: Clip.antiAlias,
                child: project.assetIcon != null
                    ? Image.asset(project.assetIcon!, fit: BoxFit.cover)
                    : Icon(
                        project.isPublished
                            ? Icons.phone_iphone_rounded
                            : Icons.code_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.title.of(locale),
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        if (!project.underDevelopment)
                          _HeaderTag(
                            label: project.isPublished
                                ? l10n.t('filter_published')
                                : l10n.t('filter_opensource'),
                          ),
                        if (project.year != null)
                          _HeaderTag(label: project.year!),
                        if (project.underDevelopment)
                          _HeaderTag(
                            label: l10n.t('under_development'),
                            icon: Icons.construction_rounded,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded, color: Colors.white),
                tooltip: l10n.t('close'),
              ),
            ],
          ),
        ),
        // ── Scrollable content ──────────────────────────────────────────
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 22, 24, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Block(
                  label: l10n.t('case_study_overview'),
                  child: Text(
                    project.description.of(locale),
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(height: 1.6),
                  ),
                ),
                _Block(
                  label: l10n.t('case_study_role'),
                  child: Text(
                    project.role.of(locale),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: primary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                if (project.features.isNotEmpty)
                  _Block(
                    label: l10n.t('case_study_features'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: project.features
                          .map((f) => _FeatureRow(
                              text: f.of(locale), color: primary))
                          .toList(),
                    ),
                  ),
                _Block(
                  label: l10n.t('case_study_impact'),
                  child: Text(
                    project.impact.of(locale),
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(height: 1.55),
                  ),
                ),
                _Block(
                  label: l10n.t('case_study_tech'),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: project.techStack
                        .map((t) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: primary.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: primary.withOpacity(0.25)),
                              ),
                              child: Text(
                                t,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
        // ── Action bar ──────────────────────────────────────────────────
        _ActionBar(project: project),
      ],
    );
  }
}

class _HeaderTag extends StatelessWidget {
  const _HeaderTag({required this.label, this.icon});
  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: Colors.white),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color:
                      Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.text, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(Icons.check_circle_rounded, size: 18, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.project});
  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final buttons = <Widget>[
      if (project.appStoreUrl != null)
        _ActionButton(
          icon: Icons.apple_rounded,
          label: l10n.t('project_app_store'),
          url: project.appStoreUrl!,
        ),
      if (project.playStoreUrl != null)
        _ActionButton(
          icon: Icons.android_rounded,
          label: l10n.t('project_play_store'),
          url: project.playStoreUrl!,
        ),
      if (project.githubUrl != null)
        _ActionButton(
          icon: Icons.code_rounded,
          label: l10n.t('project_source'),
          url: project.githubUrl!,
        ),
      if (project.demoUrl != null)
        _ActionButton(
          icon: Icons.open_in_new_rounded,
          label: l10n.t('project_demo'),
          url: project.demoUrl!,
        ),
    ];

    if (buttons.isEmpty) return const SizedBox(height: 12);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
              color: Theme.of(context).dividerColor.withOpacity(0.6)),
        ),
      ),
      child: Wrap(spacing: 10, runSpacing: 10, children: buttons),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.url,
  });
  final IconData icon;
  final String label;
  final String url;

  @override
  Widget build(BuildContext context) {
    return FilledButton.tonalIcon(
      onPressed: () => openExternalLink(url),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}
