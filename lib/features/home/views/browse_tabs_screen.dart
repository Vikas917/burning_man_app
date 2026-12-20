import '../../art/views/art_screen.dart' show ArtApiPage;
import '../../camps/views/camps_screen.dart' show CampApiPage;
import '../../events/views/events_screen.dart' show EventApiPage;
import '../../search/views/search_screen.dart';
import '../../users/views/user_screen.dart';
import 'package:flutter/material.dart';

class BrowseTabsScreen extends StatelessWidget {
  const BrowseTabsScreen({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.deepOrangeAccent,
            title: const Text('BurnTech App'),
            actions: [
              IconButton(
                icon: const Icon(Icons.search, color: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SearchPage(events: []),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.people, color: Colors.white),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => UserApiPage()),
                ),
              ),
            ],
            bottom: const TabBar(
              tabs: [
                Tab(text: '🎨 Art'),
                Tab(text: '🏕 Camps'),
                Tab(text: '📅 Events'),
              ],
            ),
          ),
          body: const TabBarView(
            children: const [ArtApiPage(), CampApiPage(), EventApiPage()],
          ),
        ),
      );
}





