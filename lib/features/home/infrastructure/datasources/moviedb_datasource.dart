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

  List<MovieEntity> _jsonToMovies(Map<String, dynamic> json) {
    final moviedbResponse = MoviedbResponseModel.fromJson(json);

    final List<MovieEntity> movies = moviedbResponse.results.where((moviedb) => moviedb.posterPath != 'no-image').map((moviedb) => MovieMapper.moviedbToEntity(moviedb)).toList();

    return movies;
  }

  @override
  Future<List<MovieEntity>> getNowPlaying({int page = 1}) async {
    final response = await dio.get('/movie/now_playing', queryParameters: {'page': page});
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<MovieEntity>> getPopular({int page = 1}) async {
    final response = await dio.get('/movie/popular', queryParameters: {'page': page});
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<MovieEntity>> getTopRated({int page = 1}) async {
    final response = await dio.get('/movie/top_rated', queryParameters: {'page': page});
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<MovieEntity>> getUpcoming({int page = 1}) async {
    final response = await dio.get('/movie/upcoming', queryParameters: {'page': page});
    return _jsonToMovies(response.data);
  }
}
