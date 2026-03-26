import 'package:flutter/material.dart';

/// Compact chip used for total-ms labels and cache-hit badges.
final class TimingChartBadge extends StatelessWidget {
  /// Creates a badge.
  const TimingChartBadge(this.label, this.color, {super.key});

  /// Text content.
  final String label;

  /// Background fill.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3.0),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
