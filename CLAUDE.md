# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Cinemapedia is a Flutter application for browsing movies using The MovieDB API. The project follows Clean Architecture with clear separation between domain, infrastructure, and presentation layers.

## Setup

**Environment Configuration:**
- Copy `.env.template` to `.env`
- Add your MovieDB API key: `MOVIEDB_KEY=your_api_key_here`
- The app loads environment variables from `.env` using `flutter_dotenv`

**Development Commands:**
```bash
# Run the app
flutter run

# Run tests
flutter test

# Run linter
flutter analyze

# Clean build artifacts
flutter clean

# Get dependencies
flutter pub get
```

## Architecture

**Clean Architecture Pattern:**

The project follows Clean Architecture with three main layers:

1. **Domain Layer** (`lib/domain/`):
   - `entities/`: Core business objects (Movie, Actor)
   - `datasources/`: Abstract data source contracts
   - `repositories/`: Abstract repository contracts
   - No dependencies on external packages, pure Dart

2. **Infrastructure Layer** (`lib/infrastructure/`):
   - `datasources/`: Concrete implementations of data sources (MoviedbDatasource, ActorMoviedbDatasource)
   - `repositories/`: Repository implementations that delegate to datasources
   - `models/`: DTOs for external API responses (MovieDB API models)
   - `mappers/`: Convert API models to domain entities
   - Uses Dio for HTTP requests to TheMovieDB API

3. **Presentation Layer** (`lib/presentation/`):
   - `providers/`: Riverpod state management (StateNotifierProvider pattern)
   - `screens/`: Top-level screen widgets
   - `views/`: Reusable view components used within screens (HomeView, FavoritesView)
   - `widgets/`: Reusable UI components
   - `delegates/`: Custom delegates (search)

**State Management:**
- Uses Riverpod 2.x with StateNotifierProvider
- Provider pattern: Repository providers inject dependencies, feature providers manage state
- Providers organized by feature in `lib/presentation/providers/`

**Navigation:**
- Uses `go_router_plus` for declarative routing
- Router configuration in `lib/config/router/app_router.dart`
- Routes support page indexing (bottom nav) and nested routes (movie details)
- Main route pattern: `/:page` with child route `movie/:movieId`

**Data Flow:**
1. UI → Provider → Repository → Datasource → API
2. API Response → Mapper → Entity → Provider → UI

## Key Patterns

**Repository Pattern:**
- Repositories are interfaces in domain layer
- Implementations in infrastructure inject and delegate to datasources
- Allows swapping data sources without changing domain logic

**Pagination:**
- Movie providers use `MoviesNotifier` with `loadNextPage()` method
- Tracks `currentPage` and `isLoading` state
- Appends new results to existing state

**Provider Organization:**
- Feature-specific providers: `movies_providers.dart`, `actors_by_movie_provider.dart`
- Repository providers inject datasources: `movies_repository_provider.dart`
- Centralized exports in `lib/presentation/providers/providers.dart`

**Screen/View Pattern:**
- Screens are top-level containers (e.g., `HomeScreen`)
- Views are modular components used within screens (e.g., `HomeView`, `FavoritesView`)
- HomeScreen uses IndexedStack for bottom navigation between views

## External APIs

**TheMovieDB API:**
- Base URL: `https://api.themoviedb.org/3`
- API key loaded from `.env` via `Environment.MOVIEDB_KEY`
- Language: es-ES
- Endpoints: now_playing, popular, top_rated, upcoming, movie details, search
- Configured in `MoviedbDatasource` with Dio client

## Common Tasks

**Adding a New Movie Category:**
1. Add method to `MoviesDataSource` abstract class
2. Implement in `MoviedbDatasource`
3. Add method to `MoviesRepository` abstract class
4. Implement in `MovieRepositoryImpl`
5. Create StateNotifierProvider in `movies_providers.dart`
6. Use provider in UI components

**Creating a New Feature:**
1. Define entities in `lib/domain/entities/`
2. Create datasource contract in `lib/domain/datasources/`
3. Create repository contract in `lib/domain/repositories/`
4. Implement datasource in `lib/infrastructure/datasources/`
5. Create models and mappers in `lib/infrastructure/`
6. Implement repository in `lib/infrastructure/repositories/`
7. Create providers in `lib/presentation/providers/`
8. Build UI in `lib/presentation/screens/` or `lib/presentation/widgets/`

**Working with Navigation:**
- Routes defined in `lib/config/router/app_router.dart`
- Use `context.go()` or `context.push()` for navigation
- Bottom nav routes: `/0`, `/1`, `/2` (HomeView, placeholder, FavoritesView)
- Movie details: `/:page/movie/:movieId`
