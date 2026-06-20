import 'package:flutter/material.dart';

class CircularProgressIndicatorWidget extends StatelessWidget {
  final double value;
  final double size;
  final double strokeWidth;
  final Color color;
  final String label;
  final String? subtitle;

  const CircularProgressIndicatorWidget({
    super.key,
    required this.value,
    this.size = 100,
    this.strokeWidth = 8,
    required this.color,
    required this.label,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: value / 100,
              strokeWidth: strokeWidth,
              backgroundColor: color.withOpacity(0.2),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size * 0.18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: size * 0.1,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
