import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/widgets/movies/favorite_heart_icon.dart';
import 'package:flutter/material.dart';

typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

class SearchMovieDelegate extends SearchDelegate<Movie?> {
  final SearchMoviesCallback searchMovies;
  List<Movie> initialMovies;

  StreamController<bool> isLoadingStream = StreamController.broadcast();
  StreamController<List<Movie>> debouncedMovies = StreamController.broadcast();
  Timer? _debounceTimer;

  SearchMovieDelegate({
    required this.searchMovies,
    this.initialMovies = const [],
  }) : super(searchFieldLabel: 'Buscar películas');

  void clearStreams() {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    debouncedMovies.close();
  }

  void _onQueryChanged(String query) {
    isLoadingStream.add(true);

    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      final movies = await searchMovies(query);
      debouncedMovies.add(movies);
      initialMovies = movies;
      isLoadingStream.add(false);
    });
  }

  Widget _buildSearch(BuildContext context) {
    return StreamBuilder(
      initialData: initialMovies,
      stream: debouncedMovies.stream,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final movies = snapshot.data ?? [];

        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 0,
            crossAxisSpacing: 0,
            childAspectRatio: 0.55,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            if (movies.isEmpty) {
              return Center(
                child: Text(
                  'No hay resultados para "$query"',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              );
            }
            return _MovieItem(
                movie: movies[index],
                onMovieSelected: (context, movie) {
                  clearStreams();
                  close(context, movie);
                });
          },
        );
      },
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    // Aquí se construyen las acciones de la barra de búsqueda, como el botón de limpiar
    final Widget icono;

    return [
      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream,
        builder: (context, snapshot) {
          if (snapshot.data ?? false) {
            return SpinPerfect(
              duration: const Duration(milliseconds: 100),
              child: IconButton(
                icon: const Icon(Icons.refresh_rounded),
                onPressed: () {
                  query = '';
                },
              ),
            );
          }

          return FadeIn(
            duration: const Duration(milliseconds: 100),
            child: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                query = '';
              },
            ),
          );
        },
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    // Aquí se construye el botón de retroceso a la pagina anterior
    return IconButton(
      icon: const Icon(Icons.arrow_back_rounded),
      onPressed: () {
        clearStreams();
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // Aquí se mostrarían los resultados de la búsqueda
    return _buildSearch(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // Aquí se mostrarían las sugerencias basadas en la consulta actual
    _onQueryChanged(query);
    return _buildSearch(context);
  }
}

class _MovieItem extends StatelessWidget {
  final Movie movie;
  final Function onMovieSelected;

  const _MovieItem({required this.movie, required this.onMovieSelected});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onMovieSelected(context, movie),
      child: Container(
        width: 100,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                FadeIn(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      movie.posterPath,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: FavoriteHeartIcon(
                    movie: movie,
                    iconSize: 14,
                    padding: 3,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
