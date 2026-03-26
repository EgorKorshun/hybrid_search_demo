import 'package:flutter/material.dart';

/// Bold section title used across Config Lab cards.
final class ConfigLabSectionHeader extends StatelessWidget {
  /// Creates the header.
  const ConfigLabSectionHeader(this.text, {super.key});

  /// Visible label.
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context)
          .textTheme
          .titleSmall
          ?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
