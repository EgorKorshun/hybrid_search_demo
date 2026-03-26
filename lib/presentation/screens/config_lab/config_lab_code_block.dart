import 'package:flutter/material.dart';

/// Dark monospace block for illustrating generated `copyWith` snippets.
final class ConfigLabCodeBlock extends StatelessWidget {
  /// Creates the block.
  const ConfigLabCodeBlock(this.code, {super.key});

  /// Multi-line source text.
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
              fontFamily: 'monospace',
              fontSize: 11.0,
              color: Colors.greenAccent,
            ),
          ),
        ),
      ),
    );
  }
}
