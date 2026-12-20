import 'package:burning_man_app/core/widgets/app_loader.dart';
import 'package:burning_man_app/core/widgets/error_view.dart';
import 'package:burning_man_app/features/events/views/event_details_screen.dart';
import 'package:burning_man_app/features/events/viewmodels/events_viewmodel.dart';
import 'package:burning_man_app/features/events/widgets/event_list.dart';
import 'package:burning_man_app/features/favorites/viewmodels/favorites_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadEvents();
    });
  }

  Future<void> _loadEvents() async {
    final eventsViewModel = context.read<EventsViewModel>();
    await eventsViewModel.loadEvents();
    if (!mounted) return;
    context.read<FavoritesViewModel>().setEvents(eventsViewModel.events);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<EventsViewModel>();
    return Scaffold(
      backgroundColor: Colors.orange[50],
      body: viewModel.isLoading
          ? const AppLoader()
          : viewModel.errorMessage != null
              ? ErrorView(
                  message: viewModel.errorMessage!,
                  onRetry: _loadEvents,
                )
              : EventList(
                  events: viewModel.events,
                  onEventTap: (event) => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EventDetailsScreen(event: event),
                    ),
                  ),
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadEvents,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

typedef EventApiPage = EventsScreen;