import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../utils/cv_actions.dart';
import '../../utils/link_utils.dart';
import '../../data/portfolio_data.dart';
import '../theme/app_theme.dart';
import '../widgets/section_wrapper.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onNavigate});

  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isWide = MediaQuery.sizeOf(context).width >= 900;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  scheme.primary.withOpacity(0.12),
                  Theme.of(context).scaffoldBackgroundColor,
                  AppTheme.accentViolet.withOpacity(0.10),
                ]
              : [
                  scheme.primary.withOpacity(0.10),
                  Theme.of(context).scaffoldBackgroundColor,
                  AppTheme.accentViolet.withOpacity(0.06),
                ],
        ),
      ),
      child: Stack(
        children: [
          // Decorative soft blobs
          Positioned(
            top: -80,
            right: -60,
            child: _Blob(color: scheme.primary.withOpacity(0.18), size: 260),
          ),
          Positioned(
            bottom: -100,
            left: -40,
            child: _Blob(
                color: AppTheme.accentViolet.withOpacity(0.14), size: 220),
          ),
          SectionWrapper(
            reveal: false,
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 3,
                        child: _HeroContent(
                            l10n: l10n, onNavigate: onNavigate),
                      ),
                      const SizedBox(width: 48),
                      const _HeroAvatar(),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _HeroAvatar(),
                      const SizedBox(height: 32),
                      _HeroContent(l10n: l10n, onNavigate: onNavigate),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, color.withOpacity(0)]),
      ),
    );
  }
}

class _HeroAvatar extends StatelessWidget {
  const _HeroAvatar();

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Glow ring
          Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  primary,
                  AppTheme.accentViolet,
                  AppTheme.accentAmber,
                  primary,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: primary.withOpacity(0.35),
                  blurRadius: 40,
                  spreadRadius: 4,
                ),
              ],
            ),
          ),
          // Inner circle with monogram.
          // To use a real photo: place it in assets/images/profile.jpg,
          // declare the folder in pubspec.yaml, and swap the child below for
          // ClipOval(child: Image.asset('assets/images/profile.jpg', fit: BoxFit.cover)).
          Container(
            width: 204,
            height: 204,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
            alignment: Alignment.center,
            child: ShaderMask(
              shaderCallback: (rect) => LinearGradient(
                colors: [primary, AppTheme.accentViolet],
              ).createShader(rect),
              child: const Text(
                'MM',
                style: TextStyle(
                  fontSize: 76,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -2,
                ),
              ),
            ),
          ),
          // Flutter badge
          Positioned(
            bottom: 8,
            right: 8,
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).cardColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Icon(Icons.flutter_dash, size: 26, color: primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroContent extends StatelessWidget {
  const _HeroContent({required this.l10n, required this.onNavigate});
  final AppLocalizations l10n;
  final ValueChanged<String> onNavigate;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final primary = scheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Availability badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.green.withOpacity(0.4)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                    color: Colors.green, shape: BoxShape.circle),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.t('hero_available'),
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          l10n.t('hero_greeting'),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: scheme.onSurface.withOpacity(0.6),
              ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.t('hero_name'),
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: 52,
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 6),
        ShaderMask(
          shaderCallback: (rect) => LinearGradient(
            colors: [primary, AppTheme.accentViolet],
          ).createShader(rect),
          child: Text(
            l10n.t('hero_title'),
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            l10n.t('hero_subtitle'),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurface.withOpacity(0.72),
                ),
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => onNavigate('projects'),
              icon: const Icon(Icons.rocket_launch_rounded, size: 18),
              label: Text(l10n.t('view_projects')),
            ),
            OutlinedButton.icon(
              onPressed: () => onNavigate('contact'),
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
              label: Text(l10n.t('contact_me')),
            ),
            OutlinedButton.icon(
              onPressed: openCvInNewTab,
              icon: const Icon(Icons.description_outlined, size: 18),
              label: Text(l10n.t('view_cv')),
            ),
          ],
        ),
        const SizedBox(height: 26),
        Row(
          children: [
            _SocialIconBtn(
                tooltip: 'GitHub',
                icon: Icons.code_rounded,
                url: socialLinks['github']!),
            _SocialIconBtn(
                tooltip: 'LinkedIn',
                icon: Icons.business_center_outlined,
                url: socialLinks['linkedin']!),
            _SocialIconBtn(
                tooltip: 'Email',
                icon: Icons.email_outlined,
                url: socialLinks['email']!),
          ],
        ),
      ],
    );
  }
}

class _SocialIconBtn extends StatefulWidget {
  const _SocialIconBtn({
    required this.tooltip,
    required this.icon,
    required this.url,
  });
  final String tooltip;
  final IconData icon;
  final String url;

  @override
  State<_SocialIconBtn> createState() => _SocialIconBtnState();
}

class _SocialIconBtnState extends State<_SocialIconBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Tooltip(
        message: widget.tooltip,
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: () => openExternalLink(widget.url),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: primary.withOpacity(_hovered ? 0.18 : 0.08),
                border: Border.all(
                    color: primary.withOpacity(_hovered ? 0.6 : 0.25)),
              ),
              child: Icon(widget.icon, size: 20, color: primary),
            ),
          ),
        ),
      ),
    );
  }
}
