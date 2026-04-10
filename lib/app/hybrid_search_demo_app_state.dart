import 'dart:async';

import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import 'package:hybrid_search_demo/app/app_initialization_screen.dart';
import 'package:hybrid_search_demo/app/hybrid_search_demo_app.dart';
import 'package:hybrid_search_demo/domain/search/search_service.dart';

/// Coordinates logging subscriptions and wires the [MaterialApp] theme graph.
final class HybridSearchDemoAppState extends State<HybridSearchDemoApp> {
  final List<LogRecord> _logRecords = <LogRecord>[];
  late final SearchService _searchService;
  late final StreamSubscription<LogRecord> _logSubscription;

  @override
  void initState() {
    super.initState();

    // Иерархия нужна, чтобы уровень задавался на `HybridSearchEngine` и доходили
    // FINE / FINEST (кэш эмбеддингов, тайминги поиска).
    hierarchicalLoggingEnabled = true;
    Logger.root.level = Level.ALL;
    Logger('HybridSearchEngine').level = Level.ALL;

    _logSubscription =
        Logger('HybridSearchEngine').onRecord.listen((LogRecord record) {
      if (mounted) {
        setState(() => _logRecords.add(record));
      }
    });

    _searchService = SearchService(embedCacheSize: 32);
  }

  @override
  void dispose() {
    _logSubscription.cancel();
    _searchService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hybrid Search Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5C6BC0),
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5C6BC0),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: AppInitializationScreen(
        searchService: _searchService,
        logRecords: _logRecords,
      ),
    );
  }
}
