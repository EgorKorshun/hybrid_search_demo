import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

import 'package:hybrid_search_demo/presentation/screens/search/search_tab_state.dart';
import 'package:hybrid_search_demo/domain/search/search_service.dart';

/// Primary surface for interactive hybrid search, batch queries, and logs.
final class SearchTab extends StatefulWidget {
  /// Creates the tab.
  const SearchTab({
    super.key,
    required this.searchService,
    required this.logRecords,
  });

  /// Engine façade shared with the rest of the app.
  final SearchService searchService;

  /// Global log sink populated by the root logger subscription.
  final List<LogRecord> logRecords;

  @override
  State<SearchTab> createState() => SearchTabState();
}
