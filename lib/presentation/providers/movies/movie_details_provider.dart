import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';

final movieDetailsProvider = NotifierProvider<MovieMapNotifier, Map<String, Movie>>(MovieMapNotifier.new);

typedef GetMovieCallback = Future<Movie> Function(String movieId);

class MovieMapNotifier extends Notifier<Map<String, Movie>> {
  GetMovieCallback get getMovie => ref.watch(movieRepositoryProvider).getMovieDetails;

  @override
  Map<String, Movie> build() {
    return {};
  }

  Future<void> loadMovie(String movieId) async {
    if (state[movieId] != null) return;
    print('Realizando la petición');

    final Movie movie = await getMovie(movieId);

    state = {...state, movieId: movie};
  }
}
