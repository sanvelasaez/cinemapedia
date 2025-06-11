import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_movie.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_movie_details.dart';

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
        releaseDate: moviedbMovie.releaseDate!,
        title: moviedbMovie.title,
        video: moviedbMovie.video,
        voteAverage: moviedbMovie.voteAverage,
        voteCount: moviedbMovie.voteCount,
      );

  static Movie movieDetailsToEntity(MoviedbMovieDetails moviedbMovieDetails) => Movie(
        adult: moviedbMovieDetails.adult,
        backdropPath: moviedbMovieDetails.backdropPath != ''
            ? 'https://image.tmdb.org/t/p/w500${moviedbMovieDetails.backdropPath}'
            : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
        genreIds: moviedbMovieDetails.genres.map((e) => e.name).toList(),
        id: moviedbMovieDetails.id,
        originalLanguage: moviedbMovieDetails.originalLanguage,
        originalTitle: moviedbMovieDetails.originalTitle,
        overview: moviedbMovieDetails.overview,
        popularity: moviedbMovieDetails.popularity,
        posterPath: moviedbMovieDetails.posterPath != ''
            ? 'https://image.tmdb.org/t/p/w500${moviedbMovieDetails.posterPath}'
            : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg',
        releaseDate: moviedbMovieDetails.releaseDate,
        title: moviedbMovieDetails.title,
        video: moviedbMovieDetails.video,
        voteAverage: moviedbMovieDetails.voteAverage,
        voteCount: moviedbMovieDetails.voteCount,
      );
}
