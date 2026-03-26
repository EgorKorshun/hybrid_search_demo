import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_ranking_panel.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_section_header.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_tab.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_float16_panel.dart';

/// Owns controllers shared between toolkit experiments.
final class ToolkitTabState extends State<ToolkitTab> {
  final TextEditingController _queryController =
      TextEditingController(text: 'flutter state management');
  final TextEditingController _questionController =
      TextEditingController(text: 'How to manage state in Flutter?');

  @override
  void dispose() {
    _queryController.dispose();
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toolkit'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          const ToolkitSectionHeader('SearchRanking — static utilities'),
          const SizedBox(height: 10.0),
          ToolkitRankingPanel(
            queryController: _queryController,
            questionController: _questionController,
          ),
          const SizedBox(height: 24.0),
          const ToolkitSectionHeader('Float16Store — binary embedding format'),
          const SizedBox(height: 10.0),
          const ToolkitFloat16Panel(),
        ],
      ),
    );
  }
}
