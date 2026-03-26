import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/presentation/widgets/batch/batch_result_row.dart';

/// Visualises every query/result pair returned by `searchBatch`.
final class BatchPanel extends StatelessWidget {
  /// Creates the panel.
  const BatchPanel({
    super.key,
    required this.queries,
    required this.batchResults,
  });

  /// Parallel query strings.
  final List<String> queries;

  /// One result list per query (aligned by index).
  final List<List<SearchResult>> batchResults;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      color: colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(Icons.batch_prediction,
                    size: 16.0, color: colorScheme.primary),
                const SizedBox(width: 6.0),
                Text(
                  'Related searches  (searchBatch)',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: colorScheme.primary),
                ),
              ],
            ),
            const SizedBox(height: 10.0),
            for (int i = 0; i < queries.length; i++) ...<Widget>[
              BatchResultRow(
                query: queries[i],
                results: batchResults.length > i
                    ? batchResults[i]
                    : <SearchResult>[],
              ),
              if (i < queries.length - 1)
                const Divider(height: 16.0, indent: 0.0),
            ],
          ],
        ),
      ),
    );
  }
}
