import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/domain/corpus/corpus_builder.dart';
import 'package:hybrid_search_demo/domain/corpus/faq_dataset.dart';

void main() {
  group('buildSearchEntries', () {
    test('produces one entry per FAQ row with 1-based ids', () {
      final List<SearchEntry> entries = buildSearchEntries();
      expect(entries.length, kFaqDataset.length);
      expect(entries.first.id, 1);
      expect(entries.last.id, entries.length);
    });

    test('categories and questions are non-empty', () {
      final List<SearchEntry> entries = buildSearchEntries();
      for (final SearchEntry e in entries) {
        expect(e.category, isNotEmpty);
        expect(e.question, isNotEmpty);
        expect(e.answer, isNotEmpty);
      }
    });
  });

  group('buildEntryEmbeddings', () {
    test('embedding count matches entry count', () {
      final List<SearchEntry> entries = buildSearchEntries();
      final embeddings = buildEntryEmbeddings(entries);
      expect(embeddings.length, entries.length);
    });
  });
}
