import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import 'package:hybrid_search_demo/presentation/widgets/log/log_panel_state.dart';

/// Collapsible console fed by `package:logging` records.
final class LogPanel extends StatefulWidget {
  /// Creates the panel.
  const LogPanel({super.key, required this.records});

  /// Shared list owned by the root widget state.
  final List<LogRecord> records;

  @override
  State<LogPanel> createState() => LogPanelState();
}
