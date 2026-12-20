import 'package:burning_man_app/app/app_theme.dart';
import 'package:burning_man_app/app/app_routes.dart';
import 'package:burning_man_app/core/constants/app_constants.dart';
import 'package:burning_man_app/features/auth/data/auth_repository.dart';
import 'package:burning_man_app/features/auth/presentation/auth_view_model.dart';
import 'package:burning_man_app/features/calendar/repositories/calendar_repository.dart';
import 'package:burning_man_app/features/calendar/viewmodels/calendar_viewmodel.dart';
import 'package:burning_man_app/features/chat/data/chat_repository.dart';
import 'package:burning_man_app/features/chat/presentation/chat_view_model.dart';
import 'package:burning_man_app/features/profile/repositories/profile_repository.dart';
import 'package:burning_man_app/features/profile/viewmodels/profile_viewmodel.dart';
import 'package:burning_man_app/features/art/repositories/art_repository.dart';
import 'package:burning_man_app/features/art/viewmodels/art_viewmodel.dart';
import 'package:burning_man_app/features/camps/repositories/camps_repository.dart';
import 'package:burning_man_app/features/camps/viewmodels/camps_viewmodel.dart';
import 'package:burning_man_app/features/events/repositories/event_repository.dart';
import 'package:burning_man_app/features/events/repositories/event_repository_impl.dart';
import 'package:burning_man_app/features/events/viewmodels/events_viewmodel.dart';
import 'package:burning_man_app/features/search/viewmodels/search_viewmodel.dart';
import 'package:burning_man_app/features/users/data/user_repository.dart';
import 'package:burning_man_app/features/users/presentation/user_view_model.dart';
import 'package:burning_man_app/features/home/viewmodels/home_viewmodel.dart';
import 'package:burning_man_app/features/map/repositories/map_repository.dart';
import 'package:burning_man_app/features/map/viewmodels/map_viewmodel.dart';
import 'package:burning_man_app/features/favorites/viewmodels/favorites_viewmodel.dart';
import 'package:burning_man_app/features/media/presentation/video_view_model.dart';
import 'package:burning_man_app/features/media/data/media_repository.dart';
import 'package:burning_man_app/features/shorts/presentation/shorts_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppDependencies extends StatelessWidget {
  const AppDependencies({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ArtRepository>(create: (_) => ArtRepository()),
        ChangeNotifierProvider<ArtViewModel>(
          create: (context) => ArtViewModel(context.read<ArtRepository>()),
        ),
        Provider<CampsRepository>(create: (_) => CampsRepository()),
        ChangeNotifierProvider<CampsViewModel>(
          create: (context) => CampsViewModel(context.read<CampsRepository>()),
        ),
        Provider<EventRepository>(create: (_) => EventRepositoryImpl()),
        ChangeNotifierProvider<EventsViewModel>(
          create: (context) => EventsViewModel(context.read<EventRepository>()),
        ),
        ChangeNotifierProvider<SearchViewModel>(
          create: (context) => SearchViewModel(context.read<EventRepository>()),
        ),
        Provider<AuthRepository>(create: (_) => AuthRepository()),
        ChangeNotifierProvider<AuthViewModel>(
          create: (context) => AuthViewModel(context.read<AuthRepository>()),
        ),
        Provider<CalendarRepository>(create: (_) => CalendarRepository()),
        ChangeNotifierProvider<CalendarViewModel>(
          create: (context) => CalendarViewModel(context.read<CalendarRepository>()),
        ),
        Provider<ChatRepository>(create: (_) => ChatRepository()),
        ChangeNotifierProvider<ChatViewModel>(
          create: (context) => ChatViewModel(context.read<ChatRepository>()),
        ),
        Provider<ProfileRepository>(create: (_) => ProfileRepository()),
        ChangeNotifierProvider<ProfileViewModel>(
          create: (context) => ProfileViewModel(context.read<ProfileRepository>()),
        ),
        Provider<UserRepository>(create: (_) => UserRepository()),
        ChangeNotifierProvider<UserViewModel>(
          create: (context) => UserViewModel(context.read<UserRepository>()),
        ),
        Provider<MapRepository>(create: (_) => MapRepository()),
        ChangeNotifierProvider<MapViewModel>(
          create: (context) => MapViewModel(context.read<MapRepository>()),
        ),
        ChangeNotifierProvider<FavoritesViewModel>(
          create: (_) => FavoritesViewModel(),
        ),
        ChangeNotifierProvider<VideoViewModel>(create: (_) => VideoViewModel()),
        Provider<MediaRepository>(create: (_) => MediaRepository()),
        ChangeNotifierProvider<HomeViewModel>(
          create: (_) => HomeViewModel(),
        ),
        ChangeNotifierProvider<ShortsViewModel>(
          create: (_) => ShortsViewModel(),
        ),
      ],
      child: const BurningManApp(),
    );
  }
}

class BurningManApp extends StatelessWidget {
  const BurningManApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}




