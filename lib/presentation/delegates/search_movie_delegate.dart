import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

class SearchMovieDelegate extends SearchDelegate<Movie?> {
  SearchMovieDelegate() : super(searchFieldLabel: 'Buscar Películas');

  @override
  List<Widget>? buildActions(BuildContext context) {
    // Aquí se construyen las acciones de la barra de búsqueda, como el botón de limpiar
    return [
      FadeIn(
        animate: query.isNotEmpty,
        duration: const Duration(milliseconds: 100),
        child: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
          },
        ),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    // Aquí se construye el botón de retroceso a la pagina anterior
    return IconButton(
      icon: const Icon(Icons.arrow_back_rounded),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    // Aquí se mostrarían los resultados de la búsqueda
    return Center(child: Text('Resultados para "$query"'));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // Aquí se mostrarían las sugerencias basadas en la consulta actual
    return Center(child: Text('Sugerencias para "$query"'));
  }
}
