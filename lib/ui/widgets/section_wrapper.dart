import 'package:flutter/material.dart';

import 'animated_reveal.dart';

class SectionWrapper extends StatelessWidget {
  const SectionWrapper({
    super.key,
    required this.child,
    this.background,
    this.reveal = true,
  });

  final Widget child;
  final Color? background;

  /// When true, the section fades/slides in as it scrolls into view.
  final bool reveal;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width >= 1200
        ? 120.0
        : width >= 900
            ? 72.0
            : 20.0;

    final content = ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1200),
      child: reveal ? AnimatedReveal(child: child) : child,
    );

    return Container(
      width: double.infinity,
      color: background,
      padding:
          EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 72),
      child: content,
    );
  }
}
