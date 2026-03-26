import 'package:flutter/material.dart';

/// Compact label used for score and method chips in the detail sheet.
final class EntryDetailMetricBadge extends StatelessWidget {
  /// Creates a badge.
  const EntryDetailMetricBadge(this.text, this.color, {super.key});

  /// Visible caption.
  final String text;

  /// Background colour.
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
          text,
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
