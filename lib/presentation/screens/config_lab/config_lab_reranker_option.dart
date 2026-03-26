import 'package:flutter/material.dart';

/// Radio-style row for choosing a [RerankerMode] preset.
final class ConfigLabRerankerOption extends StatelessWidget {
  /// Creates the row.
  const ConfigLabRerankerOption({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  /// Mode caption.
  final String label;

  /// Whether this row represents the active mode.
  final bool selected;

  /// Invoked when the row is pressed.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.0),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4.0),
        child: Row(
          children: <Widget>[
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 18.0,
              color: selected ? colorScheme.primary : colorScheme.outline,
            ),
            const SizedBox(width: 10.0),
            Text(
              label,
              style: TextStyle(fontSize: 13.0, color: colorScheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }
}
