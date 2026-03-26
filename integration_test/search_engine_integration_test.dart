import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:hybrid_search_demo/domain/domain.dart';

/// End-to-end check: SQLite (FFI) + embeddings + hybrid engine query path.
///
/// Run: `flutter test integration_test/search_engine_integration_test.dart`
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('SearchService initializes and returns hybrid search results', (
    WidgetTester tester,
  ) async {
    final SearchService service = SearchService();

    try {
      await service.initialize();
      expect(service.isInitialized, isTrue);
      expect(service.entryCount, kFaqDataset.length);

      final SearchWithMetadataResult response =
          await service.searchWithMetadata('flutter', limit: 5);

      expect(response.results, isNotEmpty);
      expect(response.metadata.totalMs, greaterThanOrEqualTo(0.0));
      expect(response.metadata.embedMs, greaterThanOrEqualTo(0.0));

      final List<List<SearchResult>> batch = await service.searchBatch(
        <String>['dart', 'widget'],
        limit: 2,
      );
      expect(batch.length, 2);
      expect(batch.every((List<SearchResult> r) => r.isNotEmpty), isTrue);
    } finally {
      await service.dispose();
      expect(service.isInitialized, isFalse);
    }
  });
}
