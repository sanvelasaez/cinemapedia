import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsByMovieProvider = NotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>(ActorsByMovieNotifier.new);

typedef GetActorsCallback = Future<List<Actor>> Function(String movieId);

class ActorsByMovieNotifier extends Notifier<Map<String, List<Actor>>> {
  GetActorsCallback get getMovie => ref.watch(actorsRepositoryProvider).getActorsByMovie;

  @override
  Map<String, List<Actor>> build() {
    return {};
  }

  Future<void> loadActors(String movieId) async {
    if (state[movieId] != null) return;
    final List<Actor> actors = await getMovie(movieId);
    state = {...state, movieId: actors};
  }
}
