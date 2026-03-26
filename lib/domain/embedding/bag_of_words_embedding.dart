import 'dart:math';
import 'dart:typed_data';

/// Fixed 32-term vocabulary aligned with the synthetic FAQ corpus.
///
/// Projects arbitrary text onto a dense vector by marking which vocabulary
/// terms occur, then L2-normalising. This keeps the demo self-contained with
/// no ONNX assets or network round-trips.
final class BagOfWordsEmbedding {
  BagOfWordsEmbedding._();

  /// Lexicon order matches the FAQ keyword distribution (Flutter/Dart topics).
  static const List<String> vocabulary = <String>[
    'flutter',
    'dart',
    'widget',
    'state',
    'build',
    'async',
    'await',
    'future',
    'stream',
    'isolate',
    'null',
    'provider',
    'bloc',
    'animation',
    'navigation',
    'route',
    'http',
    'network',
    'database',
    'test',
    'debug',
    'performance',
    'layout',
    'scaffold',
    'material',
    'platform',
    'stateful',
    'stateless',
    'riverpod',
    'key',
    'context',
    'hot',
  ];

  static const Set<String> _stopwords = <String>{
    'a',
    'an',
    'the',
    'is',
    'in',
    'to',
    'of',
    'and',
    'or',
    'for',
    'on',
    'at',
    'with',
    'how',
    'what',
    'when',
    'where',
    'why',
    'do',
    'use',
    'does',
    'work',
    'make',
    'get',
    'set',
    'from',
    'by',
    'be',
    'are',
    'was',
    'were',
    'has',
    'have',
    'had',
    'it',
    'its',
    'this',
    'that',
    'these',
    'those',
    'between',
    'each',
    'vs',
    'vs.',
    'vs,',
  };

  /// Returns content tokens with English stop-words removed.
  static List<String> tokenize(String text) {
    return text
        .toLowerCase()
        .split(RegExp(r'[^a-z0-9]+'))
        .where((String w) => w.isNotEmpty && !_stopwords.contains(w))
        .toList();
  }

  /// Produces a unit-length [Float32List] bag-of-words vector for [text].
  static Float32List vectorFor(String text) {
    final Float32List v = Float32List(vocabulary.length);
    for (final String word in tokenize(text)) {
      final int idx = vocabulary.indexOf(word);
      if (idx >= 0) {
        v[idx] = 1.0;
      }
    }
    double norm = 0.0;
    for (final double x in v) {
      norm += x * x;
    }
    norm = sqrt(norm);
    if (norm > 0.0) {
      for (int i = 0; i < v.length; i++) {
        v[i] /= norm;
      }
    }
    return v;
  }
}
