import 'dart:math';

import 'package:flutter_test/flutter_test.dart';

import 'package:hybrid_search_demo/domain/embedding/bag_of_words_embedding.dart';

void main() {
  group('BagOfWordsEmbedding', () {
    test('tokenize strips stopwords and lowercases', () {
      expect(
        BagOfWordsEmbedding.tokenize('What IS Flutter?'),
        contains('flutter'),
      );
      expect(BagOfWordsEmbedding.tokenize('the a an'), isEmpty);
    });

    test('vectorFor L2-normalises a single vocabulary hit', () {
      final v = BagOfWordsEmbedding.vectorFor('flutter');
      double sumSq = 0.0;
      for (int i = 0; i < v.length; i++) {
        sumSq += v[i] * v[i];
      }
      expect(sumSq, closeTo(1.0, 1e-5));
      final flutterIndex = BagOfWordsEmbedding.vocabulary.indexOf('flutter');
      expect(flutterIndex, greaterThanOrEqualTo(0));
      expect(v[flutterIndex], closeTo(1.0, 1e-5));
    });

    test('vectorFor is zero when no vocabulary terms match', () {
      final v = BagOfWordsEmbedding.vectorFor('zzz unknown xyz');
      expect(v.every((double x) => x == 0.0), isTrue);
    });

    test('vectorFor normalises multiple hits', () {
      final v = BagOfWordsEmbedding.vectorFor('flutter dart');
      double norm = 0.0;
      for (int i = 0; i < v.length; i++) {
        norm += v[i] * v[i];
      }
      expect(sqrt(norm), closeTo(1.0, 1e-5));
    });
  });
}
