import 'dart:typed_data';

import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

/// Custom [RerankerInterface] that adds a fixed bonus to a chosen category.
///
/// Delegates the baseline ordering to [HeuristicReranker], then reapplies a
/// scalar boost so FAQ groups can be emphasised in the demo UI.
final class CategoryBoostReranker implements RerankerInterface {
  /// Creates a reranker that lifts [boostedCategory] by [scoreBoost].
  const CategoryBoostReranker({
    required this.boostedCategory,
    this.scoreBoost = 0.3,
  });

  /// Category label that receives the additive bonus (matches FAQ `category`).
  final String boostedCategory;

  /// Absolute score increment applied to matching rows before re-sorting.
  final double scoreBoost;

  @override
  List<SearchResult> rerank(
    String query,
    RerankerCandidates candidates,
    Set<int> keywordMatchIds, {
    int limit = 3,
    Float32List? queryEmbedding,
    Set<int>? ftsIds,
    List<String>? contentWords,
  }) {
    final List<SearchResult> baseRanked = const HeuristicReranker().rerank(
      query,
      candidates,
      keywordMatchIds,
      limit: limit * 2,
      queryEmbedding: queryEmbedding,
      ftsIds: ftsIds,
      contentWords: contentWords,
    );

    final List<SearchResult> boosted = baseRanked.map((SearchResult r) {
      if (r.entry.category == boostedCategory) {
        return SearchResult(
          entry: r.entry,
          score: r.score + scoreBoost,
          method: 'category-boost($boostedCategory)',
        );
      }
      return r;
    }).toList()
      ..sort((SearchResult a, SearchResult b) => b.score.compareTo(a.score));

    return boosted.take(limit).toList();
  }
}
