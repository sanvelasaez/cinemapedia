import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(SearchQueryNotifier.new);

final searchedMoviesProvider = NotifierProvider<SearchedMoviesNotifier, List<Movie>>(SearchedMoviesNotifier.new);

typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() {
    return '';
  }

  void update(String query) {
    state = query;
  }
}

class SearchedMoviesNotifier extends Notifier<List<Movie>> {
  SearchMoviesCallback get searchMovies => ref.watch(movieRepositoryProvider).searchMovies;

  @override
  List<Movie> build() {
    return [];
  }

  Future<List<Movie>> searchMovieByQuery(String query) async {
    final movies = await searchMovies(query);
    ref.read(searchQueryProvider.notifier).update(query);
    state = movies;
    return movies;
  }
}
