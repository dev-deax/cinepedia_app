import 'package:cinepedia_app/features/home/domain/entities/actor_entity.dart';
import 'package:cinepedia_app/features/home/domain/repositories/actors_repository.dart';
import 'package:cinepedia_app/features/home/infrastructure/datasources/actor_moviedb_datasource.dart';

class ActorRepositoryImpl extends ActorsRepository {
  final ActorMoviedbDatasource moviedbDatasource;

  ActorRepositoryImpl({required this.moviedbDatasource});

  @override
  Future<List<ActorEntity>> getActorsByMovieId(String movieId) {
    return moviedbDatasource.getActorsByMovieId(movieId);
  }
}
