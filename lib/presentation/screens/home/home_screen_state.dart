import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_tab.dart';
import 'package:hybrid_search_demo/presentation/screens/home/home_screen.dart';
import 'package:hybrid_search_demo/presentation/screens/search/search_tab.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_tab.dart';

/// Manages bottom navigation state while keeping each tab subtree alive.
final class HomeScreenState extends State<HomeScreen> {
  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedTabIndex,
        children: <Widget>[
          SearchTab(
            searchService: widget.searchService,
            logRecords: widget.logRecords,
          ),
          const ToolkitTab(),
          ConfigLabTab(
            searchService: widget.searchService,
            onConfigurationChanged: () {
              widget.onSearchServiceChanged();
              setState(() {});
            },
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTabIndex,
        onDestinationSelected: (int index) =>
            setState(() => _selectedTabIndex = index),
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.construction_rounded),
            label: 'Toolkit',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune),
            label: 'Config Lab',
          ),
        ],
      ),
    );
  }
}
