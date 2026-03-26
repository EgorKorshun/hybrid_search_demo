import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_tab_state.dart';
import 'package:hybrid_search_demo/domain/search/search_service.dart';

/// Interactive dashboard for tuning hybrid parameters and engine lifecycle.
final class ConfigLabTab extends StatefulWidget {
  /// Creates the tab.
  const ConfigLabTab({
    super.key,
    required this.searchService,
    required this.onConfigurationChanged,
  });

  /// Shared engine façade.
  final SearchService searchService;

  /// Parent hook invoked after reconfigure / dispose / reinit.
  final VoidCallback onConfigurationChanged;

  @override
  State<ConfigLabTab> createState() => ConfigLabTabState();
}
