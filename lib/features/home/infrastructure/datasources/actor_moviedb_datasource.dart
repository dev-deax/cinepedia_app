import 'package:cinepedia_app/config/constants/environment.dart';
import 'package:cinepedia_app/features/home/domain/datasources/actors_datasource.dart';
import 'package:cinepedia_app/features/home/domain/entities/actor_entity.dart';
import 'package:cinepedia_app/features/home/infrastructure/mappers/actor_mapper.dart';
import 'package:cinepedia_app/features/home/infrastructure/models/moviedb/credits_response_model.dart';
import 'package:dio/dio.dart';

class ActorMoviedbDatasource extends ActorsDatasource {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.themoviedb.org/3', queryParameters: {
    'api_key': Environment.theMovieDbKey,
    'language': 'es-MX',
  }));
  @override
  Future<List<ActorEntity>> getActorsByMovieId(String movieId) async {
    final response = await dio.get('/movie/$movieId/credits');
    final credits = CreditsResponseModel.fromJson(response.data);

    return credits.cast.map((cast) => ActorMapper.castToEntity(cast)).toList();
  }
}
