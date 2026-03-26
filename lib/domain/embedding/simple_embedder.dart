import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/domain/embedding/bag_of_words_embedding.dart';

/// Lightweight [Embedder] that maps text to a 32-D bag-of-words vector.
///
/// The implementation intentionally avoids neural models so the sample stays
/// portable: swap this class for an ONNX-backed embedder in production.
final class SimpleEmbedder implements Embedder {
  /// Creates a const embedder instance (no runtime state).
  const SimpleEmbedder();

  @override
  Future<Embedding> embed(String text) async =>
      BagOfWordsEmbedding.vectorFor(text);

  @override
  List<String> contentWords(String text) => BagOfWordsEmbedding.tokenize(text);
}
