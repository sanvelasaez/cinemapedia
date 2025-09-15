import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView();

  @override
  HomeViewState createState() => HomeViewState();
}

class HomeViewState extends ConsumerState<HomeView> {
  @override
  void initState() {
    super.initState();
    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
    ref.read(popularMoviesProvider.notifier).loadNextPage();
    ref.read(upcomingMoviesProvider.notifier).loadNextPage();
    ref.read(topRatedMoviesProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final initialLoading = ref.watch(initialLoadingProvider);
    if (initialLoading) return const FullScreenLoader();

    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final slideShowMovies = ref.watch(moviesSlideshowProvider);
    final popularMovies = ref.watch(popularMoviesProvider);
    final upcomingMovies = ref.watch(upcomingMoviesProvider);
    final topRatedMovies = ref.watch(topRatedMoviesProvider);

    return Visibility(
      visible: !initialLoading,
      child: CustomScrollView(
        slivers: [
          const SliverAppBar(
            floating: true,
            flexibleSpace: FlexibleSpaceBar(
              title: CustomAppBar(),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Column(
                  children: [
                    MoviesSlideShow(movies: slideShowMovies),
                    // Bloque en cines
                    MoviesHorizontalView(
                      movies: nowPlayingMovies,
                      title: 'En cines',
                      subTitle: 'Lunes 20',
                      loadNextPage: () => ref.read(nowPlayingMoviesProvider.notifier).loadNextPage(),
                    ),
                    // Bloque proximamente
                    MoviesHorizontalView(
                      movies: upcomingMovies,
                      title: 'Proximamente',
                      subTitle: 'En este mes',
                      loadNextPage: () => ref.read(upcomingMoviesProvider.notifier).loadNextPage(),
                    ),
                    // Mejor valoradas
                    MoviesHorizontalView(
                      movies: topRatedMovies,
                      title: 'Mejor valoradas',
                      //subTitle: '',
                      loadNextPage: () => ref.read(topRatedMoviesProvider.notifier).loadNextPage(),
                    ),
                    // Bloque populares
                    MoviesHorizontalView(
                      movies: popularMovies,
                      title: 'Populares',
                      //subTitle: '',
                      loadNextPage: () => ref.read(popularMoviesProvider.notifier).loadNextPage(),
                    ),

                    const SizedBox(height: 20),
                  ],
                );
              },
              childCount: 1,
            ),
          )
        ],
      ),
    );
  }
}
