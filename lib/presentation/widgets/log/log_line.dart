import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

/// Single log record row with level-based colouring.
final class LogLine extends StatelessWidget {
  /// Creates the line.
  const LogLine(this.record, {super.key});

  /// Underlying logging record.
  final LogRecord record;

  Color _levelColor() => switch (record.level.value) {
        >= 900 => Colors.red,
        >= 800 => Colors.orange,
        >= 700 => Colors.yellow,
        _ => Colors.greenAccent,
      };

  String _levelLabel() => switch (record.level.value) {
        >= 900 => 'SEVERE',
        >= 800 => 'WARN ',
        >= 700 => 'INFO ',
        >= 500 => 'FINE ',
        _ => 'TRACE',
      };

  @override
  Widget build(BuildContext context) {
    final Color color = _levelColor();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            _levelLabel(),
            style: TextStyle(
              color: color,
              fontSize: 10.0,
              fontWeight: FontWeight.bold,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(width: 8.0),
          Expanded(
            child: Text(
              record.message,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10.0,
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
