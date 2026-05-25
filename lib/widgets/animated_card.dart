import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'app_palette.dart';

/// Tap-responsive premium card (glass-ready) with subtle lift + scale.
class AnimatedCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final double radius;
  final String? heroTag;

  const AnimatedCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.radius = 26,
    this.heroTag,
  });

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final card = AnimatedScale(
      duration: 140.ms,
      curve: Curves.easeOut,
      scale: _pressed ? 0.985 : 1,
      child: AnimatedContainer(
        duration: 220.ms,
        curve: Curves.easeOutCubic,
        padding: widget.padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius),
          color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.06 : 0.55),
          border: Border.all(
            color: (b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue).withValues(alpha: _pressed ? 0.45 : 0.20),
            width: 1.1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: b == Brightness.dark ? 0.30 : 0.10),
              blurRadius: _pressed ? 14 : 22,
              offset: Offset(0, _pressed ? 10 : 16),
            ),
          ],
        ),
        child: widget.child,
      ),
    );

    final body = widget.onTap == null
        ? card
        : GestureDetector(
            onTapDown: (_) => setState(() => _pressed = true),
            onTapCancel: () => setState(() => _pressed = false),
            onTapUp: (_) {
              setState(() => _pressed = false);
              widget.onTap?.call();
            },
            child: card,
          );

    if (widget.heroTag == null) return body;
    return Hero(tag: widget.heroTag!, child: body);
  }
}

