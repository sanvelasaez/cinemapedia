import 'package:cinemapedia/config/database/database.dart';
import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:drift/drift.dart' as drift;

class DriftDatasource extends LocalStorageDatasource {
  final AppDatabase database;

  DriftDatasource([AppDatabase? databaseToUse]) : database = databaseToUse ?? db;

  @override
  Future<bool> isMovieFavorite(int movieId) async {
    // Construir query
    final query = database.select(database.favoriteMovies)..where((table) => table.movieId.equals(movieId));

    // Ejecutar query
    final favoriteMovie = await query.getSingleOrNull();

    // Devolver resultado
    return favoriteMovie != null;
  }

  @override
  Future<List<Movie>> loadFavoriteMovies({int limit = 20, int offset = 0}) async {
    // Construir query
    final query = database.select(database.favoriteMovies)
      ..limit(limit, offset: offset)
      ..orderBy([(t) => drift.OrderingTerm(expression: t.createdAt, mode: drift.OrderingMode.desc)]);

    // Ejecutar query
    final favoriteMoviesRows = await query.get();

    // Devolver resultado
    return favoriteMoviesRows
        .map((row) => Movie(
              id: row.movieId,
              title: row.title,
              originalTitle: row.originalTitle,
              posterPath: row.posterPath,
              backdropPath: row.backdropPath,
              voteAverage: row.voteAverage,
              adult: false,
              genreIds: [],
              originalLanguage: '',
              overview: '',
              popularity: 0,
              releaseDate: DateTime.now(),
              video: false,
              voteCount: 0,
            ))
        .toList();
  }

  @override
  Future<void> toggleFavoriteMovie(Movie movie) async {
    final isFavoriteMovie = await isMovieFavorite(movie.id);

    if (isFavoriteMovie) {
      // Eliminar de favoritos
      final deleteQuery = database.delete(database.favoriteMovies)
        ..where((table) => table.movieId.equals(movie.id));
      await deleteQuery.go();
      return;
    }

    // Agregar a favoritos
    await database.into(database.favoriteMovies).insert(
          FavoriteMoviesCompanion.insert(
            movieId: movie.id,
            title: movie.title,
            originalTitle: movie.originalTitle,
            posterPath: movie.posterPath,
            backdropPath: movie.backdropPath,
            voteAverage: drift.Value(movie.voteAverage),
          ),
        );
  }

  @override
  Future<void> deleteAllFavoriteMovies() async {
    final deleteQuery = database.delete(database.favoriteMovies);
    await deleteQuery.go();
  }
}
