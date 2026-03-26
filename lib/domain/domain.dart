/// Domain layer: hybrid search engine integration, corpus, and embeddings.
///
/// UI code should depend on [SearchService] and DTOs from this layer only,
/// not on `flutter_hybrid_search` types directly (except where passed through).
library;

export 'bag_of_words_embedding.dart';
export 'category_boost_reranker.dart';
export 'corpus_builder.dart';
export 'faq_dataset.dart';
export 'float16_sample_encoder.dart';
export 'reranker_mode.dart';
export 'search_service.dart';
export 'search_with_metadata_result.dart';
export 'simple_embedder.dart';
