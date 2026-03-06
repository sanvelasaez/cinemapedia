import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_masonry_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends ConsumerState<FavoritesView> {
  @override
  void initState() {
    super.initState();
    ref.read(favoriteMoviesProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final favoriteMovies = ref.watch(favoriteMoviesProvider);
    final movieList = favoriteMovies.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Favoritos'),
        elevation: 0,
        actions: [
          if (movieList.isNotEmpty)
            PopupMenuButton(
              onSelected: (value) {
                if (value == 'delete_all') {
                  _showDeleteConfirmationDialog(context);
                }
              },
              itemBuilder: (BuildContext context) => [
                const PopupMenuItem(
                  value: 'delete_all',
                  child: Row(
                    children: [
                      Icon(Icons.delete_forever_rounded, color: Colors.red),
                      SizedBox(width: 8),
                      Text('Eliminar todos'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: movieList.isEmpty
          ? const Center(
              child: Text(
                'No tienes películas favoritas',
                style: TextStyle(fontSize: 16),
              ),
            )
          : MoviesMasonryGrid(
              movies: movieList,
              loadNextPage: ref.read(favoriteMoviesProvider.notifier).loadNextPage,
            ),
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('Eliminar todos los favoritos'),
        content: const Text(
            '¿Estás seguro de que deseas eliminar todas las películas favoritas? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop();
              await ref.read(favoriteMoviesProvider.notifier).deleteAllFavorites();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Todos los favoritos han sido eliminados'),
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            },
            child: const Text(
              'Eliminar',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
