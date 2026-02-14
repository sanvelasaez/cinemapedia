import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final nowPlayingMoviesProvider = NotifierProvider<NowPlayingMoviesNotifier, List<Movie>>(NowPlayingMoviesNotifier.new);

final popularMoviesProvider = NotifierProvider<PopularMoviesNotifier, List<Movie>>(PopularMoviesNotifier.new);

final topRatedMoviesProvider = NotifierProvider<TopRatedMoviesNotifier, List<Movie>>(TopRatedMoviesNotifier.new);

final upcomingMoviesProvider = NotifierProvider<UpcomingMoviesNotifier, List<Movie>>(UpcomingMoviesNotifier.new);

typedef MovieCallback = Future<List<Movie>> Function({int page});

// Base class for movie notifiers
abstract class MoviesNotifier extends Notifier<List<Movie>> {
  int currentPage = 0;
  bool isLoading = false;

  MovieCallback get fetchMoreMovies;

  @override
  List<Movie> build() {
    return [];
  }

  Future<void> loadNextPage() async {
    if (isLoading) return;
    isLoading = true;

    currentPage++;
    final List<Movie> movies = await fetchMoreMovies(page: currentPage);
    state = [...state, ...movies];

    await Future.delayed(const Duration(milliseconds: 300));
    isLoading = false;
  }
}

class NowPlayingMoviesNotifier extends MoviesNotifier {
  @override
  MovieCallback get fetchMoreMovies => ref.watch(movieRepositoryProvider).getNowPlaying;
}

class PopularMoviesNotifier extends MoviesNotifier {
  @override
  MovieCallback get fetchMoreMovies => ref.watch(movieRepositoryProvider).getPopular;
}

class TopRatedMoviesNotifier extends MoviesNotifier {
  @override
  MovieCallback get fetchMoreMovies => ref.watch(movieRepositoryProvider).getTopRated;
}

class UpcomingMoviesNotifier extends MoviesNotifier {
  @override
  MovieCallback get fetchMoreMovies => ref.watch(movieRepositoryProvider).getUpcoming;
}
