# Architecture

This project uses a gradual MVVM structure with Provider.

## Layers

- `lib/features/<feature>/views/`: Feature screens and page-level UI.
- `lib/features/<feature>/viewmodels/`: Provider state and user actions.
- `lib/features/<feature>/repositories/`: Feature data coordination and caching.
- `lib/features/<feature>/data/`: Remote and local data sources.
- `lib/core/`: Shared constants, services, utilities, widgets, and networking.
- `lib/shared/`: Reusable UI and models shared across features.
- `lib/app/`: App composition, routes, and theme.

## Feature data flow

Art, Camps, and Events now own their viewmodels and repositories:

- `ArtViewModel`
- `CampsViewModel`
- `EventsViewModel`

Remote requests use `ApiClient`; map, art-routing, camps, events, and calendar persistence are separated by feature. Events use `EventModel`, remote and local data sources, and a repository that can fall back to cached events.

## Dependency setup

`AppDependencies` in `lib/app/app.dart` creates shared repository and view-model instances with Provider. Screens read view models through `context.watch` and `context.read` instead of storing HTTP state locally.

## Migration rules

- Screens should only build UI and forward user actions.
- View models should expose loading/error/data state and call repositories.
- Repositories should convert external APIs/storage into app data.
- Keep model and data classes outside widget files.

## Expanded feature migration

- Auth: `AuthRepository` and `AuthViewModel`
- Calendar: `CalendarRepository` and `CalendarViewModel`
- Chat: `ChatRepository` and `ChatViewModel`
- Profile: `ProfileRepository` and `ProfileViewModel`
- Users: `UserRepository` and `UserViewModel`

Active navigation points to feature screens. Art, camps, events, search, map, calendar, favorites, profile, and now each use feature-owned viewmodels; events use `EventModel` and separate remote/local data sources. Obsolete root-level screen aliases and commented prototype files have been removed. UI views no longer own the corresponding API, persistence, or location operations.

## Final migrated areas

- Map: `MapRepository` and `MapViewModel`
- Favorites: `FavoritesViewModel`; search: `SearchViewModel`
- Media/player: `MediaRepository` and `VideoViewModel`
- Home navigation: `HomeViewModel` and `HomeBottomNavigationBar`
- Shorts: `ShortsViewModel`
- Event details: FavoritesViewModel
- Art map: `MapViewModel` plus `MapRepository` routing

`main.dart` is the only active Dart file at the `lib/` root; app composition is in `app/app.dart`. Active screens use feature-specific views, viewmodels, repositories, data sources, and widgets. Auth, chat, media, news, shorts, and users remain as additional feature folders because they are active parts of the app.
