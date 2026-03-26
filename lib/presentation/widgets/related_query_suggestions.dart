/// Heuristic follow-up queries used to showcase batch search in the demo.
///
/// The mapping is intentionally simple: it inspects lowercase keywords and
/// returns three correlated strings that tend to hit distinct FAQ rows.
List<String> relatedQueriesFor(String query) {
  final String normalized = query.toLowerCase();

  if (_containsAny(normalized, <String>[
    'state',
    'provider',
    'bloc',
    'riverpod',
    'setstate',
  ])) {
    return <String>['provider', 'bloc pattern', 'riverpod state'];
  }
  if (_containsAny(
      normalized, <String>['async', 'await', 'future', 'stream'])) {
    return <String>['dart future', 'dart stream', 'isolate concurrency'];
  }
  if (_containsAny(normalized, <String>[
    'widget',
    'build',
    'scaffold',
    'layout',
    'column',
    'row',
  ])) {
    return <String>['scaffold material', 'flutter layout', 'flutter animation'];
  }
  if (_containsAny(
      normalized, <String>['test', 'debug', 'performance', 'profile'])) {
    return <String>[
      'flutter unit test',
      'debug flutter',
      'flutter performance'
    ];
  }
  if (_containsAny(
      normalized, <String>['http', 'network', 'database', 'sqlite'])) {
    return <String>['http flutter', 'sqlite database', 'null safety dart'];
  }
  if (_containsAny(normalized, <String>['null', 'safety', 'dart'])) {
    return <String>['dart null safety', 'dart isolate', 'dart future async'];
  }
  if (_containsAny(
      normalized, <String>['animation', 'navigate', 'navigation', 'route'])) {
    return <String>[
      'flutter navigation',
      'flutter animation',
      'flutter platform'
    ];
  }
  return <String>['flutter widget', 'dart async', 'flutter state'];
}

bool _containsAny(String text, List<String> keywords) =>
    keywords.any(text.contains);
