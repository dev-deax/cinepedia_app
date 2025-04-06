import 'package:cinepedia_app/features/home/domain/entities/actor_entity.dart';

abstract class ActorsDatasource {
  Future<List<ActorEntity>> getActorsByMovieId(String movieId);
}
