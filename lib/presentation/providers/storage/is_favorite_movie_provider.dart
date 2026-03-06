import 'package:cinemapedia/presentation/providers/storage/favorite_movies_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// family: permite crear un provider que reciba un parámetro, en este caso el id de la película
// Observa favoriteMoviesProvider para determinar si una película es favorita
final isFavoriteMovieProvider = Provider.family<bool, int>(
  (ref, movieId) {
    final favoriteMovies = ref.watch(favoriteMoviesProvider);
    return favoriteMovies.containsKey(movieId);
  },
);
