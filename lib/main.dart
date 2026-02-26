import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cinemapedia/config/database/database.dart';
import 'package:cinemapedia/config/router/app_router.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await db.into(db.favoriteMovies).insert(
        FavoriteMoviesCompanion.insert(
            movieId: 1,
            title: 'The Shawshank Redemption',
            originalTitle: 'The Shawshank Redemption',
            posterPath: '/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg',
            backdropPath: '/xBKGJQsAIeweesB79KC89FpBrVr.jpg'),
      );

  final movies = await db.select(db.favoriteMovies).get();
  movies.forEach((movie) {
    print('movies: $movie');
  });

  await dotenv.load(fileName: '.env');

  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );
  }
}
