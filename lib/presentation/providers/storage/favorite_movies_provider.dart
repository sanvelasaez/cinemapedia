import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/storage/local_storage_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favoriteMoviesProvider = NotifierProvider<StorageMoviesNotifier, Map<int, Movie>>(
  () => StorageMoviesNotifier(),
);

class StorageMoviesNotifier extends Notifier<Map<int, Movie>> {
  int page = 0;

  @override
  Map<int, Movie> build() {
    return {};
  }

  Future<List<Movie>> loadNextPage() async {
    final localStorageRepository = ref.read(localStorageRepositoryProvider);

    final movies = await localStorageRepository.loadFavoriteMovies(limit: 10, offset: page * 10);
    page++;

    final tempMovies = <int, Movie>{};

    for (var movie in movies) {
      tempMovies[movie.id] = movie;
    }
    state = {...state, ...tempMovies};

    return movies;
  }

  Future<void> toggleFavorite(Movie movie) async {
    final localStorageRepository = ref.read(localStorageRepositoryProvider);

    await localStorageRepository.toggleFavoriteMovie(movie);

    final isFavorite = await localStorageRepository.isMovieFavorite(movie.id);

    if (isFavorite) {
      state = {...state, movie.id: movie};
    } else {
      state.remove(movie.id);
      state = {...state};
    }
  }

  Future<void> deleteAllFavorites() async {
    final localStorageRepository = ref.read(localStorageRepositoryProvider);
    state = {};
    page = 0;
    await localStorageRepository.deleteAllFavoriteMovies();
  }
}
