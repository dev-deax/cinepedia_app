import 'package:cinepedia_app/features/home/infrastructure/datasources/actor_moviedb_datasource.dart';
import 'package:cinepedia_app/features/home/infrastructure/repositories/actor_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// este repositorio es inmutable
final actorRepositoryProvider = Provider((ref) => ActorRepositoryImpl(moviedbDatasource: ActorMoviedbDatasource()));
