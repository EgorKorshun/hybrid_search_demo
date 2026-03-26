/// Domain layer: hybrid search engine integration, corpus, and embeddings.
///
/// UI code should depend on [SearchService] and DTOs from this layer only,
/// not on `flutter_hybrid_search` types directly (except where passed through).
library;

export 'corpus/corpus_builder.dart';
export 'corpus/faq_dataset.dart';
export 'embedding/bag_of_words_embedding.dart';
export 'embedding/float16_sample_encoder.dart';
export 'embedding/simple_embedder.dart';
export 'search/category_boost_reranker.dart';
export 'search/reranker_mode.dart';
export 'search/search_service.dart';
export 'search/search_with_metadata_result.dart';
