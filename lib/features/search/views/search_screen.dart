import 'package:burning_man_app/core/widgets/app_loader.dart';
import 'package:burning_man_app/core/widgets/empty_state.dart';
import 'package:burning_man_app/core/widgets/error_view.dart';
import 'package:burning_man_app/features/events/views/event_details_screen.dart';
import 'package:burning_man_app/features/events/widgets/event_list.dart';
import 'package:burning_man_app/features/favorites/viewmodels/favorites_viewmodel.dart';
import 'package:burning_man_app/features/search/viewmodels/search_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, List<Map<String, dynamic>>? events});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadEvents();
    });
  }

  Future<void> _loadEvents() async {
    final searchViewModel = context.read<SearchViewModel>();
    await searchViewModel.loadEvents();
    if (!mounted) return;
    context.read<FavoritesViewModel>().setEvents(searchViewModel.events);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SearchViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Events'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: viewModel.setQuery,
              decoration: InputDecoration(
                labelText: 'Search',
                hintText: 'Search for events...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: viewModel.isLoading
                  ? const AppLoader()
                  : viewModel.errorMessage != null
                      ? ErrorView(
                          message: viewModel.errorMessage!,
                          onRetry: _loadEvents,
                        )
                      : viewModel.query.trim().isEmpty
                          ? const EmptyState(message: 'Enter a search term.')
                          : EventList(
                              events: viewModel.results,
                              onEventTap: (event) => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => EventDetailsScreen(event: event),
                                ),
                              ),
                            ),
            ),
          ],
        ),
      ),
    );
  }
}