import 'package:flutter/material.dart';

/// Small bold heading separating toolkit sections.
final class ToolkitSectionHeader extends StatelessWidget {
  /// Creates the header.
  const ToolkitSectionHeader(this.title, {super.key});

  /// Visible title string.
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context)
          .textTheme
          .titleSmall
          ?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
