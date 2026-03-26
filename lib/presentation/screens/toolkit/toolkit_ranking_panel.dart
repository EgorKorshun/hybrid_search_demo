import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_ranking_panel_state.dart';

/// Live playground for static `SearchRanking` helpers.
final class ToolkitRankingPanel extends StatefulWidget {
  /// Creates the panel.
  const ToolkitRankingPanel({
    super.key,
    required this.queryController,
    required this.questionController,
  });

  /// User-editable query text.
  final TextEditingController queryController;

  /// User-editable FAQ question text.
  final TextEditingController questionController;

  @override
  State<ToolkitRankingPanel> createState() => ToolkitRankingPanelState();
}
