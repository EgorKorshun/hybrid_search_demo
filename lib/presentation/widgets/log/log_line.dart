import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

/// Single log record: полные поля [LogRecord] (время, уровень, сообщение, error, stackTrace).
final class LogLine extends StatelessWidget {
  /// Creates the line.
  const LogLine(this.record, {super.key});

  /// Underlying logging record.
  final LogRecord record;

  Color _levelColor() => switch (record.level.value) {
        >= 1200 => Colors.purpleAccent,
        >= 1000 => Colors.redAccent,
        >= 900 => Colors.red,
        >= 800 => Colors.orange,
        >= 700 => Colors.yellow,
        >= 500 => Colors.lightGreenAccent,
        _ => Colors.greenAccent,
      };

  @override
  Widget build(BuildContext context) {
    final Color color = _levelColor();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 9.0,
                      fontFamily: 'monospace',
                      height: 1.2,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: '${record.time.toIso8601String()}  '
                            '#${record.sequenceNumber}  '
                            '${record.loggerName}  ',
                      ),
                      TextSpan(
                        text: record.level.name,
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4.0),
          Text(
            record.message,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 11.0,
              fontFamily: 'monospace',
              height: 1.35,
            ),
          ),
          if (record.error != null) ...<Widget>[
            const SizedBox(height: 6.0),
            Text(
              'error: ${record.error}',
              style: const TextStyle(
                color: Colors.redAccent,
                fontSize: 10.0,
                fontFamily: 'monospace',
                height: 1.3,
              ),
            ),
          ],
          if (record.stackTrace != null) ...<Widget>[
            const SizedBox(height: 4.0),
            SelectableText(
              record.stackTrace.toString(),
              style: const TextStyle(
                color: Colors.orangeAccent,
                fontSize: 9.0,
                fontFamily: 'monospace',
                height: 1.25,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
