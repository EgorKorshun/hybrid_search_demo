import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import 'package:hybrid_search_demo/app/app_initialization_screen_state.dart';
import 'package:hybrid_search_demo/domain/search/search_service.dart';

/// Splash / error gate shown while [SearchService.initialize] runs.
///
/// Once the engine reports readiness, the widget swaps in [HomeScreen] without
/// recreating the service instance held by the root state object.
final class AppInitializationScreen extends StatefulWidget {
  /// Creates the bootstrap UI.
  const AppInitializationScreen({
    super.key,
    required this.searchService,
    required this.logRecords,
  });

  /// Shared search façade owned by the application state object.
  final SearchService searchService;

  /// Mutable log buffer streamed from `package:logging`.
  final List<LogRecord> logRecords;

  @override
  State<AppInitializationScreen> createState() =>
      AppInitializationScreenState();
}
