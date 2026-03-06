import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavoriteHeartIcon extends ConsumerWidget {
  final Movie movie;
  final double iconSize;
  final double padding;
  final bool showBackground;

  const FavoriteHeartIcon({
    super.key,
    required this.movie,
    this.iconSize = 24,
    this.padding = 6,
    this.showBackground = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteMovieProvider(movie.id));

    Widget icon = isFavorite
        ? Icon(Icons.favorite, color: Colors.red, size: iconSize)
        : Icon(Icons.favorite_border_outlined, color: Colors.white, size: iconSize);

    if (showBackground) {
      icon = Container(
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(50),
        ),
        padding: EdgeInsets.all(padding),
        child: icon,
      );
    }

    return GestureDetector(
      onTap: () {
        ref.read(favoriteMoviesProvider.notifier).toggleFavorite(movie);
      },
      child: icon,
    );
  }
}

