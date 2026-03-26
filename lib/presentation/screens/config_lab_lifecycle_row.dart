import 'package:flutter/material.dart';

/// Pill-shaped status row for boolean engine properties.
final class ConfigLabLifecycleRow extends StatelessWidget {
  /// Creates the row.
  const ConfigLabLifecycleRow(
    this.propertyName,
    this.isPositive, {
    super.key,
    this.positiveLabel,
    this.negativeLabel,
  });

  /// Left-hand identifier (e.g. `isInitialized`).
  final String propertyName;

  /// Drives background and text colours.
  final bool isPositive;

  /// Optional override when [isPositive] is true.
  final String? positiveLabel;

  /// Optional override when [isPositive] is false.
  final String? negativeLabel;

  @override
  Widget build(BuildContext context) {
    final String display =
        isPositive ? (positiveLabel ?? 'true') : (negativeLabel ?? 'false');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: <Widget>[
          Text(
            propertyName,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 12.0),
          ),
          const Spacer(),
          DecoratedBox(
            decoration: BoxDecoration(
              color: isPositive
                  ? Colors.green.withValues(alpha: 0.15)
                  : Colors.orange.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.0),
              child: Text(
                display,
                style: TextStyle(
                  fontSize: 11.0,
                  fontWeight: FontWeight.bold,
                  color: isPositive
                      ? Colors.green.shade700
                      : Colors.orange.shade700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
