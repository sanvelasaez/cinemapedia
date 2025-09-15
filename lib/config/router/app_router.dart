import 'package:go_router/go_router.dart';
import 'package:cinemapedia/presentation/screens/screens.dart';

final appRouter = GoRouter(
  initialLocation: '/0',
  routes: [
    GoRoute(
      path: '/:page',
      name: HomeScreen.name,
      builder: (content, state) {
        final pageIndex = int.parse(state.params['page'] ?? '0');
        return HomeScreen(pageIndex: pageIndex);
      },
      routes: [
        GoRoute(
          path: 'movie/:movieId', //no fucionna
          name: MovieScreen.name,
          builder: (context, state) {
            final movieId = state.params['movieId'] ?? 'no-id';
            return MovieScreen(movieId: movieId);
          },
        ),
      ],
    ),
    GoRoute(
      path: '/',
      redirect: (_, __) => '/0',
    )
  ],
);
