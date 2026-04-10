import 'package:flutter/material.dart';
import 'package:hybrid_search_demo/presentation/widgets/log/log_line.dart';
import 'package:hybrid_search_demo/presentation/widgets/log/log_panel.dart';

/// Tap header opens a full-screen sheet with all log lines.
final class LogPanelState extends State<LogPanel> {
  void _openFullLogs(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E1E),
      showDragHandle: true,
      builder: (BuildContext sheetContext) {
        final double height = MediaQuery.sizeOf(sheetContext).height * 0.92;
        return SafeArea(
          child: SizedBox(
            height: height,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(12.0, 4.0, 4.0, 8.0),
                  child: Row(
                    children: <Widget>[
                      const Icon(
                        Icons.terminal,
                        size: 20.0,
                        color: Colors.greenAccent,
                      ),
                      const SizedBox(width: 8.0),
                      const Expanded(
                        child: Text(
                          'HybridSearchEngine logs',
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (widget.records.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(right: 4.0),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.greenAccent.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 4.0,
                              ),
                              child: Text(
                                '${widget.records.length}',
                                style: const TextStyle(
                                  color: Colors.greenAccent,
                                  fontSize: 12.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white54),
                        onPressed: () => Navigator.of(sheetContext).pop(),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: widget.records.isEmpty
                      ? const Center(
                          child: Text(
                            'No log records yet — run a search.',
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 13.0,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(
                            12.0,
                            0.0,
                            12.0,
                            24.0,
                          ),
                          itemCount: widget.records.length,
                          itemBuilder: (BuildContext _, int index) =>
                              LogLine(widget.records[index]),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: const Color(0xFF1E1E1E),
      child: InkWell(
        onTap: () => _openFullLogs(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
          child: Row(
            children: <Widget>[
              const Icon(Icons.terminal, size: 16.0, color: Colors.greenAccent),
              const SizedBox(width: 8.0),
              const Expanded(
                child: Text(
                  'HybridSearchEngine logs — tap to open',
                  style: TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (widget.records.isNotEmpty)
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.greenAccent.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7.0,
                      vertical: 2.0,
                    ),
                    child: Text(
                      '${widget.records.length}',
                      style: const TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 11.0,
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 4.0),
              const Icon(
                Icons.open_in_full,
                color: Colors.greenAccent,
                size: 18.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
