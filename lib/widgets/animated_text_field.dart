import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_palette.dart';

/// Premium numeric input with glowing borders and smooth focus animations.
class AnimatedTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String? suffix;
  final int decimals;
  final void Function(String value)? onChanged;

  const AnimatedTextField({
    super.key,
    required this.controller,
    required this.label,
    this.suffix,
    this.decimals = 2,
    this.onChanged,
  });

  @override
  State<AnimatedTextField> createState() => _AnimatedTextFieldState();
}

class _AnimatedTextFieldState extends State<AnimatedTextField> {
  late final FocusNode _focusNode;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()..addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _validate(String value) {
    final normalized = value.trim().replaceAll(',', '.');
    final parsed = double.tryParse(normalized);
    setState(() {
      _hasError = parsed != null && (parsed < 0 || parsed > 20);
    });
    widget.onChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final b = Theme.of(context).brightness;
    final isFocused = _focusNode.hasFocus;
    final accent = b == Brightness.dark ? AppPalette.glowBlue : AppPalette.royalBlue;
    final errorColor = const Color(0xFFFF5A7A);
    final borderColor = _hasError
        ? errorColor
        : isFocused
            ? accent
            : Colors.white.withValues(alpha: b == Brightness.dark ? 0.20 : 0.30);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.06 : 0.40),
            border: Border.all(color: borderColor, width: isFocused || _hasError ? 1.4 : 1.0),
            boxShadow: [
              if (isFocused || _hasError)
                BoxShadow(
                  color: (isFocused && !_hasError ? accent : errorColor).withValues(alpha: 0.18),
                  blurRadius: 18,
                  spreadRadius: 0,
                  offset: const Offset(0, 10),
                ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focusNode,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d{0,2}([.,]\d{0,2})?$')),
                  ],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: b == Brightness.dark ? AppPalette.white : AppPalette.deepNavy,
                        fontWeight: FontWeight.w600,
                      ),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    labelText: widget.label,
                    labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.55 : 0.65),
                        ),
                  ),
                  onChanged: _validate,
                ),
              ),
              if (widget.suffix != null) ...[
                const SizedBox(width: 10),
                Text(
                  widget.suffix!,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Colors.white.withValues(alpha: b == Brightness.dark ? 0.65 : 0.65),
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ],
          ),
        ),
        if (_hasError) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 14),
            child: Text(
              'Entre 0 et 20',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: errorColor,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ],
    );
  }
}
