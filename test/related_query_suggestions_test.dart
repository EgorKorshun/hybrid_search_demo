import 'package:flutter_test/flutter_test.dart';

import 'package:hybrid_search_demo/presentation/widgets/common/related_query_suggestions.dart';

void main() {
  group('relatedQueriesFor', () {
    test('returns state-management batch for state keywords', () {
      final q = relatedQueriesFor('Riverpod state');
      expect(q, hasLength(3));
      expect(q.first, 'provider');
    });

    test('returns async batch for future/async keywords', () {
      final q = relatedQueriesFor('dart async await');
      expect(q, contains('dart future'));
      expect(q, contains('dart stream'));
    });

    test('returns default batch when no rule matches', () {
      final q = relatedQueriesFor('something completely different');
      expect(q, hasLength(3));
      expect(q, contains('flutter widget'));
    });
  });
}
