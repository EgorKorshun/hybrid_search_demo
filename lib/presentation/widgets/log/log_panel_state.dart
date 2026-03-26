import 'package:flutter/material.dart';
import 'package:hybrid_search_demo/presentation/widgets/log/log_line.dart';
import 'package:hybrid_search_demo/presentation/widgets/log/log_panel.dart';

/// Expansion + auto-scroll behaviour for [LogPanel].
final class LogPanelState extends State<LogPanel> {
  bool _expanded = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(LogPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_expanded && widget.records.length != oldWidget.records.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: const Color(0xFF1E1E1E),
      child: Column(
        children: <Widget>[
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.terminal,
                      size: 16.0, color: Colors.greenAccent),
                  const SizedBox(width: 8.0),
                  const Text(
                    'HybridSearchEngine logs',
                    style: TextStyle(
                      color: Colors.greenAccent,
                      fontSize: 12.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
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
                  const SizedBox(width: 8.0),
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_down
                        : Icons.keyboard_arrow_up,
                    color: Colors.greenAccent,
                    size: 18.0,
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            SizedBox(
              height: 200.0,
              child: widget.records.isEmpty
                  ? const Center(
                      child: Text(
                        'No log records yet — run a search.',
                        style: TextStyle(color: Colors.white38, fontSize: 12.0),
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 4.0,
                      ),
                      itemCount: widget.records.length,
                      itemBuilder: (BuildContext _, int index) =>
                          LogLine(widget.records[index]),
                    ),
            ),
        ],
      ),
    );
  }
}
