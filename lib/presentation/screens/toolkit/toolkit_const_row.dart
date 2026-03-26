import 'package:flutter/material.dart';

/// Displays a named `SearchRanking` constant value.
final class ToolkitConstRow extends StatelessWidget {
  /// Creates the row.
  const ToolkitConstRow(this.name, this.value, {super.key});

  /// Constant identifier.
  final String name;

  /// Numeric value.
  final double value;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: <Widget>[
          Text(
            name,
            style: TextStyle(
              fontSize: 11.0,
              fontFamily: 'monospace',
              color: colorScheme.secondary,
            ),
          ),
          const Spacer(),
          Text(
            value.toString(),
            style: TextStyle(
              fontSize: 11.0,
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
