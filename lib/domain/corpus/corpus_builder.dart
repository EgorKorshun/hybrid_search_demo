import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/domain/corpus/faq_dataset.dart';
import 'package:hybrid_search_demo/domain/embedding/bag_of_words_embedding.dart';

/// Materialises [kFaqDataset] into strongly typed [SearchEntry] rows with
/// contiguous 1-based identifiers suitable for SQLite primary keys.
List<SearchEntry> buildSearchEntries() {
  return <SearchEntry>[
    for (int i = 0; i < kFaqDataset.length; i++)
      SearchEntry(
        id: i + 1,
        category: kFaqDataset[i]['category']!,
        question: kFaqDataset[i]['question']!,
        answer: kFaqDataset[i]['answer']!,
      ),
  ];
}

/// Pre-computes L2-normalised bag-of-words vectors for every FAQ row.
///
/// Vector index `i` corresponds to [SearchEntry.id] `i + 1`.
List<Embedding> buildEntryEmbeddings(List<SearchEntry> entries) {
  return entries
      .map(
        (SearchEntry e) =>
            BagOfWordsEmbedding.vectorFor('${e.question} ${e.category}'),
      )
      .toList();
}
