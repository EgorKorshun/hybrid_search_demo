import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import 'package:hybrid_search_demo/presentation/screens/home/home_screen_state.dart';
import 'package:hybrid_search_demo/domain/search/search_service.dart';

/// Primary navigation shell with three tabs: Search, Toolkit, Config Lab.
final class HomeScreen extends StatefulWidget {
  /// Creates the home shell.
  const HomeScreen({
    super.key,
    required this.searchService,
    required this.logRecords,
    required this.onSearchServiceChanged,
  });

  /// Shared engine façade.
  final SearchService searchService;

  /// Structured log lines collected at the application root.
  final List<LogRecord> logRecords;

  /// Notifies ancestors after [SearchService.reconfigure] or similar.
  final VoidCallback onSearchServiceChanged;

  @override
  State<HomeScreen> createState() => HomeScreenState();
}
