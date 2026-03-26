import 'package:flutter/material.dart';

/// Dark code-style container for `toString()` dumps.
final class EntryDetailCodeBox extends StatelessWidget {
  /// Creates the box.
  const EntryDetailCodeBox(this.code, {super.key});

  /// Literal text to render.
  final String code;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            code,
            style: const TextStyle(
              color: Colors.greenAccent,
              fontSize: 11.0,
              fontFamily: 'monospace',
            ),
          ),
        ),
      ),
    );
  }
}
