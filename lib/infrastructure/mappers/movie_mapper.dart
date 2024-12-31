import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_movie.dart';

class MovieMapper {
  static Movie moviedbToEntity(MoviedbMovie moviedbMovie) => Movie(
        adult: moviedbMovie.adult,
        backdropPath: moviedbMovie.backdropPath != ''
            ? 'https://image.tmdb.org/t/p/w500${moviedbMovie.backdropPath}'
            : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
        genreIds: moviedbMovie.genreIds.map((e) => e.toString()).toList(),
        id: moviedbMovie.id,
        originalLanguage: moviedbMovie.originalLanguage,
        originalTitle: moviedbMovie.originalTitle,
        overview: moviedbMovie.overview,
        popularity: moviedbMovie.popularity,
        posterPath: moviedbMovie.posterPath != ''
            ? 'https://image.tmdb.org/t/p/w500${moviedbMovie.posterPath}'
            : 'noposter',
        releaseDate: moviedbMovie.releaseDate,
        title: moviedbMovie.title,
        video: moviedbMovie.video,
        voteAverage: moviedbMovie.voteAverage,
        voteCount: moviedbMovie.voteCount,
      );
}
