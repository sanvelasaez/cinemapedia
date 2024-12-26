import 'package:go_router/go_router.dart';
import 'package:cinemapedia/presentation/screens/screens.dart';

final appRouter = GoRouter(
  initialLocation: '/home',
  routes: [
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (content, state) => const HomeScreen(),
    ),
  ],
);
