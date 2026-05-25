import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'app_palette.dart';

/// Premium CTA button with animated press feedback and gradients.
class CustomButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color? accent;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.accent,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final accent = widget.accent ?? (b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue);
    final textColor = b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        duration: 160.ms,
        curve: Curves.easeOut,
        scale: _pressed ? 0.98 : 1,
        child: AnimatedContainer(
          duration: 220.ms,
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                accent.withValues(alpha: b == Brightness.dark ? 0.95 : 0.92),
                AppPalette.orange.withValues(alpha: 0.85),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: b == Brightness.dark ? 0.28 : 0.22),
                blurRadius: 26,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: textColor),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 360.ms).slideY(begin: 0.15, end: 0, duration: 420.ms, curve: Curves.easeOutCubic);
  }
}
