import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/app/hybrid_search_demo_app_state.dart';

/// Root [StatefulWidget] that owns the shared [SearchService] and log sink.
///
/// The actual state object lives in a dedicated library file to keep this
/// compilation unit focused on widget construction only.
final class HybridSearchDemoApp extends StatefulWidget {
  /// Creates the demo shell.
  const HybridSearchDemoApp({super.key});

  @override
  State<HybridSearchDemoApp> createState() => HybridSearchDemoAppState();
}
