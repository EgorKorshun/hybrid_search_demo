import 'package:flutter/material.dart';

/// Renders a `Map<String, Object>` with syntax-coloured keys/values.
final class EntryDetailMapDisplay extends StatelessWidget {
  /// Creates the display.
  const EntryDetailMapDisplay(this.map, {super.key});

  /// Serializable entry fields.
  final Map<String, Object> map;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            for (final MapEntry<String, Object> entry in map.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${entry.key}: ',
                      style: const TextStyle(
                        color: Colors.cyan,
                        fontSize: 12.0,
                        fontFamily: 'monospace',
                      ),
                    ),
                    Expanded(
                      child: Text(
                        '"${entry.value}"',
                        style: const TextStyle(
                          color: Colors.lightGreen,
                          fontSize: 12.0,
                          fontFamily: 'monospace',
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
