# CLAUDE.md

Este archivo proporciona orientación a Claude Code (claude.ai/code) cuando trabaja con el código de este repositorio.

## Descripción General

Cinemapedia es una aplicación Flutter para explorar películas usando la API de The MovieDB. El proyecto sigue Clean Architecture con separación clara entre las capas de dominio, infraestructura y presentación.

## Configuración

**Variables de entorno:**
- Copiar `.env.template` a `.env`
- Agregar la API key de MovieDB: `MOVIEDB_KEY=tu_api_key`
- La app carga las variables desde `.env` usando `flutter_dotenv`

**Comandos de desarrollo:**
```bash
# Ejecutar la app
flutter run

# Ejecutar pruebas
flutter test

# Linter
flutter analyze

# Limpiar artefactos de build
flutter clean

# Obtener dependencias
flutter pub get

# Regenerar código de Isar (necesario al modificar entidades @collection)
flutter pub run build_runner build
```

## Arquitectura

**Clean Architecture — tres capas:**

1. **Capa de Dominio** (`lib/domain/`):
   - `entities/`: Objetos de negocio (`Movie`, `Actor`)
   - `datasources/`: Contratos abstractos de fuentes de datos
   - `repositories/`: Contratos abstractos de repositorios
   - Dart puro, sin dependencias externas

2. **Capa de Infraestructura** (`lib/infrastructure/`):
   - `datasources/`: Implementaciones concretas (`MoviedbDatasource`, `ActorMoviedbDatasource`)
   - `repositories/`: Implementaciones de repositorios que delegan a los datasources
   - `models/`: DTOs para las respuestas de la API de MovieDB
   - `mappers/`: Convierten modelos de API a entidades del dominio
   - Usa Dio para las peticiones HTTP a TheMovieDB

3. **Capa de Presentación** (`lib/presentation/`):
   - `providers/`: Estado con Riverpod (patrón `StateNotifierProvider`)
   - `screens/`: Pantallas de nivel superior
   - `views/`: Componentes de vista reutilizables (`HomeView`, `FavoritesView`)
   - `widgets/`: Componentes UI reutilizables
   - `delegates/`: Delegates personalizados (búsqueda)

**Flujo de datos:**
```
UI → Provider → Repository → Datasource → API
API Response → Mapper → Entity → Provider → UI
```

## Patrones Clave

**Paginación:** Los providers de películas usan `MoviesNotifier` con `loadNextPage()`. Mantiene `currentPage` e `isLoading`, y acumula resultados en el estado existente.

**Providers:** Los providers de repositorio inyectan datasources (`movies_repository_provider.dart`). Los providers de feature gestionan el estado (`movies_providers.dart`). Exportados centralmente en `lib/presentation/providers/providers.dart`.

**Screens vs Views:** Las screens son contenedores de nivel superior (`HomeScreen`). Las views son componentes modulares usados dentro de las screens (`HomeView`, `FavoritesView`). `HomeScreen` usa `IndexedStack` para la navegación por bottom nav.

## Navegación

Configurada en `lib/config/router/app_router.dart` con `go_router_plus`.
- `/:page` → `HomeScreen` (tabs: `/0`=inicio, `/1`=placeholder, `/2`=favoritos)
- `/:page/movie/:movieId` → `MovieScreen`
- Usar `context.go()` o `context.push()` para navegar

## API Externa

**TheMovieDB API:**
- Base URL: `https://api.themoviedb.org/3`
- API key desde `.env` vía `Environment.MOVIEDB_KEY`
- Idioma: `es-ES`
- Endpoints: `now_playing`, `popular`, `top_rated`, `upcoming`, detalles de película, búsqueda

## Agregar una Nueva Categoría de Películas

1. Añadir método a la clase abstracta `MoviesDataSource`
2. Implementar en `MoviedbDatasource`
3. Añadir método a la clase abstracta `MoviesRepository`
4. Implementar en `MovieRepositoryImpl`
5. Crear `StateNotifierProvider` en `movies_providers.dart`
6. Usar el provider en los componentes UI
