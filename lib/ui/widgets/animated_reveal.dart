import 'package:flutter/material.dart';

/// Fades and slides its child in when it first scrolls into the viewport.
///
/// It hooks into the nearest [Scrollable] and reveals once the widget's top
/// edge crosses a threshold of the viewport height. If no scrollable ancestor
/// exists (e.g. in tests), it reveals immediately after first layout so that
/// content is never left invisible.
class AnimatedReveal extends StatefulWidget {
  const AnimatedReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.offset = 24,
  });

  final Widget child;

  /// Stagger delay before this item animates in.
  final Duration delay;

  /// Vertical translation (px) the child travels while revealing.
  final double offset;

  @override
  State<AnimatedReveal> createState() => _AnimatedRevealState();
}

class _AnimatedRevealState extends State<AnimatedReveal> {
  ScrollPosition? _position;
  bool _revealed = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position;
    if (_position != null) {
      _position!.addListener(_check);
      WidgetsBinding.instance.addPostFrameCallback((_) => _check());
    } else {
      // No scrollable ancestor — reveal after first frame.
      WidgetsBinding.instance.addPostFrameCallback((_) => _reveal());
    }
  }

  void _check() {
    if (_revealed || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final topY = box.localToGlobal(Offset.zero).dy;
    final screenH = MediaQuery.sizeOf(context).height;
    if (topY < screenH * 0.88) _reveal();
  }

  void _reveal() {
    if (_revealed || !mounted) return;
    _revealed = true;
    _position?.removeListener(_check);
    if (widget.delay == Duration.zero) {
      setState(() {});
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _revealed ? 1 : 0,
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: _revealed ? Offset.zero : Offset(0, widget.offset / 100),
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}
