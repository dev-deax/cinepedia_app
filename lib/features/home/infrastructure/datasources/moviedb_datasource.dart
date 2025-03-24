import 'package:cinepedia_app/config/constants/environment.dart';
import 'package:cinepedia_app/features/home/domain/datasources/movies_datasource.dart';
import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:cinepedia_app/features/home/infrastructure/mappers/movie_mapper.dart';
import 'package:cinepedia_app/features/home/infrastructure/models/moviedb/moviedb_response_model.dart';
import 'package:dio/dio.dart';

class MoviedbDatasource extends MoviesDatasource {
  final dio = Dio(BaseOptions(baseUrl: 'https://api.themoviedb.org/3', queryParameters: {
    'api_key': Environment.theMovieDbKey,
    'language': 'es-MX',
  }));

  @override
  Future<List<MovieEntity>> getNowPlaying({int page = 1}) async {
    final response = await dio.get('/movie/now_playing', queryParameters: {'page': page});

    final moviedbResponse = MoviedbResponseModel.fromJson(response.data);

    final List<MovieEntity> movies = moviedbResponse.results.where((moviedb) => moviedb.posterPath != 'no-image').map((moviedb) => MovieMapper.moviedbToEntity(moviedb)).toList();

    return movies;
  }
}
