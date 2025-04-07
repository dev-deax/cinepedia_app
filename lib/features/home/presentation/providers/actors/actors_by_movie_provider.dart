import 'package:cinepedia_app/features/home/domain/entities/actor_entity.dart';
import 'package:cinepedia_app/features/home/presentation/providers/actors/actor_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsByMovieProvider = StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<ActorEntity>>>((ref) {
  final getMovie = ref.watch(actorRepositoryProvider).getActorsByMovieId;
  return ActorsByMovieNotifier(getActors: getMovie);
});

typedef GetActorCallback = Future<List<ActorEntity>> Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String, List<ActorEntity>>> {
  ActorsByMovieNotifier({
    required this.getActors,
  }) : super({});
  final GetActorCallback getActors;

  Future<void> loadActors(String movieId) async {
    if (state[movieId] != null) return;

    final actors = await getActors(movieId);
    state = {...state, movieId: actors};
  }
}
