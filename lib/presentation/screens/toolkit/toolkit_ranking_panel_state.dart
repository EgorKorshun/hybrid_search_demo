import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_api_row.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_const_row.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_ranking_panel.dart';

/// Rebuilds whenever the text controllers notify listeners.
final class ToolkitRankingPanelState extends State<ToolkitRankingPanel> {
  @override
  void initState() {
    super.initState();
    widget.queryController.addListener(() => setState(() {}));
    widget.questionController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final String query = widget.queryController.text;
    final String question = widget.questionController.text;

    final List<String> words = SearchRanking.queryWordsForFts(query);
    final String ftsQuery = SearchRanking.buildFtsMatchQuery(words);
    final bool typoMatch =
        SearchRanking.questionMatchesWithTypo(words, question);
    final int matchCount =
        SearchRanking.countQueryWordsMatchingQuestion(words, question);
    final double conciseBoost =
        SearchRanking.conciseMatchBoostFor(words, question);

    final Map<int, double> vectorScoresById = <int, double>{
      1: 0.80,
      2: 0.60,
      3: 0.70,
      4: 0.55,
      5: 0.90,
    };
    final Set<int> ftsHits = <int>{1, 3};
    final List<int> topIds = SearchRanking.topIdsByCombinedScore(
      vectorScoresById,
      ftsHits,
      limit: 3,
    );

    const SearchResult nearPerfect = SearchResult(
      entry: SearchEntry(
        id: 1,
        category: 'Demo',
        question: 'Q1',
        answer: 'A1',
      ),
      score: 0.999,
      method: 'heuristic',
    );
    const SearchResult mid = SearchResult(
      entry: SearchEntry(
        id: 2,
        category: 'Demo',
        question: 'Q2',
        answer: 'A2',
      ),
      score: 0.70,
      method: 'heuristic',
    );
    final List<SearchResult> singlePerfect =
        SearchRanking.singleIfPerfect(<SearchResult>[nearPerfect, mid]);
    final List<SearchResult> noPerfect =
        SearchRanking.singleIfPerfect(<SearchResult>[
      mid,
      const SearchResult(
        entry: SearchEntry(
          id: 3,
          category: 'Demo',
          question: 'Q3',
          answer: 'A3',
        ),
        score: 0.65,
        method: 'heuristic',
      ),
    ]);

    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TextField(
              controller: widget.queryController,
              decoration: const InputDecoration(
                labelText: 'Query',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 10.0),
            TextField(
              controller: widget.questionController,
              decoration: const InputDecoration(
                labelText: 'Question to compare against',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const Divider(height: 24.0),
            ToolkitApiRow(
              methodName: 'queryWordsForFts(query)',
              resultText: words.isEmpty
                  ? '[]'
                  : words.map((String w) => '"$w"').join(', '),
            ),
            ToolkitApiRow(
              methodName: 'buildFtsMatchQuery(words)',
              resultText: ftsQuery.isEmpty ? '(empty)' : ftsQuery,
            ),
            ToolkitApiRow(
              methodName: 'questionMatchesWithTypo(words, question)',
              resultText: typoMatch ? '✓ true' : '✗ false',
              resultColor: typoMatch ? Colors.green : Colors.red,
            ),
            ToolkitApiRow(
              methodName: 'countQueryWordsMatchingQuestion(words, q)',
              resultText: '$matchCount word(s) matched',
            ),
            ToolkitApiRow(
              methodName: 'conciseMatchBoostFor(words, question)',
              resultText: conciseBoost.toStringAsFixed(3),
            ),
            const Divider(height: 24.0),
            Text(
              'Boost constants',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 6.0),
            ToolkitConstRow('ftsBoost', SearchRanking.ftsBoost),
            ToolkitConstRow('typoBoost', SearchRanking.typoBoost),
            ToolkitConstRow(
                'conciseMatchBoost', SearchRanking.conciseMatchBoost),
            ToolkitConstRow(
              'perfectScoreThreshold',
              SearchRanking.perfectScoreThreshold,
            ),
            const Divider(height: 24.0),
            Text(
              'topIdsByCombinedScore',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 4.0),
            Text(
              'Input: {1:0.80, 2:0.60, 3:0.70, 4:0.55, 5:0.90} | FTS hits: {1, 3}',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: colorScheme.outline),
            ),
            const SizedBox(height: 4.0),
            ToolkitApiRow(
              methodName: 'topIds (limit: 3)',
              resultText: topIds.join(' → '),
            ),
            const Divider(height: 24.0),
            Text(
              'singleIfPerfect',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 4.0),
            ToolkitApiRow(
              methodName: '[Q1:0.999, Q2:0.70] → singleIfPerfect',
              resultText:
                  '${singlePerfect.length} result(s): ${singlePerfect.map((SearchResult r) => r.entry.question).join(', ')}',
            ),
            ToolkitApiRow(
              methodName: '[Q2:0.70, Q3:0.65] → singleIfPerfect',
              resultText:
                  '${noPerfect.length} result(s) (no perfect → all kept)',
            ),
          ],
        ),
      ),
    );
  }
}
