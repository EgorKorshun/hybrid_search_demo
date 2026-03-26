import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/app/app_initialization_screen.dart';
import 'package:hybrid_search_demo/presentation/screens/home/home_screen.dart';

/// Handles async engine bootstrap and swaps between splash, error, and home UI.
final class AppInitializationScreenState
    extends State<AppInitializationScreen> {
  bool _ready = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _bootstrapEngine();
  }

  Future<void> _bootstrapEngine() async {
    try {
      await widget.searchService.initialize();
      if (mounted) {
        setState(() => _ready = true);
      }
    } on Object catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Text(
            'Init error: $_error',
            style: TextStyle(color: colorScheme.error),
          ),
        ),
      );
    }

    if (!_ready) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const CircularProgressIndicator(),
              const SizedBox(height: 20.0),
              Text(
                'Initialising search engine…',
                style: TextStyle(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 6.0),
              Text(
                'Building in-memory SQLite + BOW embeddings',
                style: TextStyle(fontSize: 12.0, color: colorScheme.outline),
              ),
            ],
          ),
        ),
      );
    }

    return HomeScreen(
      searchService: widget.searchService,
      logRecords: widget.logRecords,
      onSearchServiceChanged: () => setState(() {}),
    );
  }
}
