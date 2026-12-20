import 'package:burning_man_app/features/home/views/browse_tabs_screen.dart';
import 'package:burning_man_app/features/home/viewmodels/home_viewmodel.dart';
import 'package:burning_man_app/features/home/widgets/bottom_navigation_bar.dart';
import 'package:burning_man_app/features/map/views/map_screen.dart';
import 'package:burning_man_app/features/now/views/now_screen.dart';
import 'package:burning_man_app/features/news/views/news_screen.dart';
import 'package:burning_man_app/features/shorts/views/shorts_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final _pages = <Widget>[
    const MapScreen(),
    NowPage(),
    const BrowseTabsScreen(),
    ShortsPage(),
    NewsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final navigation = context.watch<HomeViewModel>();
    return Scaffold(
      body: _pages[navigation.selectedIndex],
      bottomNavigationBar: HomeBottomNavigationBar(
        selectedIndex: navigation.selectedIndex,
        onTap: context.read<HomeViewModel>().selectIndex,
      ),
    );
  }
}