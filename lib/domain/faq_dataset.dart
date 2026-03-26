/// Raw FAQ rows used to build the in-memory corpus.
///
/// Each map contains `category`, `question`, and `answer` keys. The dataset
/// mirrors typical Flutter/Dart documentation topics so hybrid search can be
/// exercised offline.
const List<Map<String, String>> kFaqDataset = <Map<String, String>>[
  // Basics
  <String, String>{
    'category': 'Basics',
    'question': 'What is Flutter?',
    'answer':
        "Flutter is Google's open-source UI toolkit for building natively compiled "
            'applications for mobile, web, and desktop from a single Dart codebase.',
  },
  <String, String>{
    'category': 'Basics',
    'question': 'What is Dart?',
    'answer':
        'Dart is a client-optimized, strongly typed programming language developed by Google. '
            'It powers Flutter and compiles to native ARM or JavaScript.',
  },
  <String, String>{
    'category': 'Basics',
    'question': 'What is a widget in Flutter?',
    'answer':
        'Everything in Flutter is a widget — the fundamental building block of the UI. '
            'Widgets describe the configuration of an element in the widget tree.',
  },
  <String, String>{
    'category': 'Basics',
    'question': 'How does hot reload work in Flutter?',
    'answer':
        'Hot reload injects updated source code files into the running Dart Virtual Machine, '
            'then rebuilds the widget tree while preserving app state.',
  },
  <String, String>{
    'category': 'Basics',
    'question': 'What is BuildContext in Flutter?',
    'answer':
        'BuildContext is a handle to the location of a widget in the widget tree. '
            'It is used to look up inherited widgets, navigate, and access theme data.',
  },
  <String, String>{
    'category': 'Basics',
    'question': 'How to use keys in Flutter widgets?',
    'answer':
        'Keys preserve the state of widgets when they move in the widget tree. '
            'Use GlobalKey to access state, ValueKey for list items, and UniqueKey for ephemeral widgets.',
  },
  // State Management
  <String, String>{
    'category': 'State Management',
    'question': 'How to manage state in Flutter?',
    'answer':
        'Flutter offers many state management solutions: setState for local state, '
            'Provider, Riverpod, BLoC, and Redux for shared or complex state.',
  },
  <String, String>{
    'category': 'State Management',
    'question': 'What is the Provider package?',
    'answer':
        'Provider is a wrapper around InheritedWidget that makes it easy to expose and consume '
            'values anywhere in the widget tree without boilerplate.',
  },
  <String, String>{
    'category': 'State Management',
    'question': 'How to use setState in a StatefulWidget?',
    'answer':
        'Call setState(() { ... }) inside a StatefulWidget to notify the framework to schedule '
            'a rebuild for that widget and its subtree.',
  },
  <String, String>{
    'category': 'State Management',
    'question': 'What is BLoC pattern in Flutter?',
    'answer':
        'BLoC (Business Logic Component) separates UI from business logic using streams. '
            'Events go in, states come out, keeping widgets reactive and testable.',
  },
  <String, String>{
    'category': 'State Management',
    'question': 'What is Riverpod for Flutter state management?',
    'answer':
        'Riverpod is a reactive caching and data-binding framework that improves on Provider '
            'by being compile-safe, supporting multiple providers of the same type.',
  },
  <String, String>{
    'category': 'State Management',
    'question': 'StatefulWidget vs StatelessWidget — when to use each?',
    'answer':
        "Use StatelessWidget when the UI depends only on configuration. Use StatefulWidget "
            'when the widget needs to track mutable state that can change over time.',
  },
  // Async & Concurrency
  <String, String>{
    'category': 'Async & Concurrency',
    'question': 'What is a Future in Dart?',
    'answer':
        "A Future represents a potential value or error that will be available at some point "
            "in time. It is Dart's way of modelling asynchronous operations.",
  },
  <String, String>{
    'category': 'Async & Concurrency',
    'question': 'How to use async and await in Dart?',
    'answer':
        'Mark a function with async and use await before a Future to pause execution '
            'until the Future completes, without blocking the event loop.',
  },
  <String, String>{
    'category': 'Async & Concurrency',
    'question': 'What is a Stream in Dart?',
    'answer': 'A Stream provides a sequence of asynchronous events. '
        'Use streams for real-time data, WebSocket messages, or continuous sensor input.',
  },
  <String, String>{
    'category': 'Async & Concurrency',
    'question': 'How do isolates work in Dart?',
    'answer':
        "Isolates are Dart's model for parallel execution. Each isolate has its own memory heap "
            'and communicates via message passing, preventing data races.',
  },
  <String, String>{
    'category': 'Async & Concurrency',
    'question': 'What is null safety in Dart?',
    'answer':
        'Null safety ensures variables cannot hold null unless explicitly declared nullable (T?). '
            'This eliminates null reference exceptions at compile time.',
  },
  <String, String>{
    'category': 'Async & Concurrency',
    'question': 'How to handle async errors with Future in Dart?',
    'answer':
        'Use try/catch with await inside an async function, or chain .catchError() on a Future '
            'for error handling in promise-style code.',
  },
  // UI & Layout
  <String, String>{
    'category': 'UI & Layout',
    'question': 'How to create animations in Flutter?',
    'answer':
        "Flutter's animation system is based on typed Animation objects and AnimationController. "
            'Use Tween, CurvedAnimation, and AnimatedBuilder for fine-grained control.',
  },
  <String, String>{
    'category': 'UI & Layout',
    'question': 'How to navigate between screens in Flutter?',
    'answer': 'Flutter uses Navigator to manage a stack of routes. '
        'Push a route with Navigator.push() and pop with Navigator.pop().',
  },
  <String, String>{
    'category': 'UI & Layout',
    'question': 'What is a Scaffold widget in Material Flutter?',
    'answer':
        'Scaffold implements the basic Material Design visual layout structure, providing '
            'app bar, drawer, floating action button, and body slots.',
  },
  <String, String>{
    'category': 'UI & Layout',
    'question': 'How to create layouts with Column and Row in Flutter?',
    'answer':
        'Column and Row are flex-based layout widgets. Use mainAxisAlignment and '
            'crossAxisAlignment to control how children are positioned in the layout.',
  },
  <String, String>{
    'category': 'UI & Layout',
    'question': 'What is Material Design theming in Flutter?',
    'answer':
        "Flutter's Material library provides a ThemeData object that defines colour schemes, "
            'typography, and widget styles applied throughout the app.',
  },
  <String, String>{
    'category': 'UI & Layout',
    'question': 'How to handle platform differences in Flutter?',
    'answer':
        'Use Platform.isAndroid / Platform.isIOS checks, or the adaptive widget pattern, '
            'to deliver a native-feeling experience on each platform.',
  },
  // Testing & Tools
  <String, String>{
    'category': 'Testing & Tools',
    'question': 'How to write unit tests in Flutter?',
    'answer':
        'Flutter uses the test package for unit testing. Annotate test functions with test(), '
            'group related tests with group(), and assert with expect().',
  },
  <String, String>{
    'category': 'Testing & Tools',
    'question': 'How to debug Flutter apps?',
    'answer':
        'Flutter DevTools provides a suite of performance and debugging tools, including '
            'the widget inspector, CPU profiler, memory timeline, and network tab.',
  },
  <String, String>{
    'category': 'Testing & Tools',
    'question': 'How to make HTTP requests in Flutter?',
    'answer':
        'Use the http package for simple requests or dio for advanced features like interceptors. '
            'Always handle network errors with try/catch.',
  },
  <String, String>{
    'category': 'Testing & Tools',
    'question': 'How to use SQLite database in Flutter?',
    'answer':
        'Use the sqflite package to interact with SQLite databases on device. '
            'Open a database, run migrations on onCreate, and query with typed Dart methods.',
  },
  <String, String>{
    'category': 'Testing & Tools',
    'question': 'How to optimize Flutter app performance?',
    'answer':
        'Profile your app with Flutter DevTools to find jank. Reduce rebuilds with const widgets, '
            'use RepaintBoundary, lazy load lists with ListView.builder.',
  },
  <String, String>{
    'category': 'Basics',
    'question': 'How to build a Flutter app for multiple platforms?',
    'answer':
        'Flutter supports iOS, Android, Web, macOS, Windows, and Linux from a single codebase. '
            'Use flutter build <platform> to compile for each target.',
  },
];
