import 'package:flutter/material.dart';

/// Two-column row for API name + evaluated result text.
final class ToolkitApiRow extends StatelessWidget {
  /// Creates the row.
  const ToolkitApiRow({
    super.key,
    required this.methodName,
    required this.resultText,
    this.resultColor,
  });

  /// Left column: API signature.
  final String methodName;

  /// Right column: formatted output.
  final String resultText;

  /// Optional colour override for the result.
  final Color? resultColor;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 5,
            child: Text(
              methodName,
              style: TextStyle(
                fontSize: 11.0,
                fontFamily: 'monospace',
                color: colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            flex: 3,
            child: Text(
              resultText,
              style: TextStyle(
                fontSize: 11.0,
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
                color: resultColor ?? colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
