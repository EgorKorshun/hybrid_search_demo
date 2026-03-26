import 'package:flutter/material.dart';

/// Monospace section heading inside the entry inspector.
final class EntryDetailSectionTitle extends StatelessWidget {
  /// Creates the title.
  const EntryDetailSectionTitle(this.text, {super.key});

  /// Raw label text.
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontFamily: 'monospace',
            fontWeight: FontWeight.bold,
          ),
    );
  }
}
