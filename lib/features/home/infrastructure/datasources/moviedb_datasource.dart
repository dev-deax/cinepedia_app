import 'package:cinepedia_app/config/constants/environment.dart';
import 'package:cinepedia_app/features/home/domain/domain.dart';
import 'package:cinepedia_app/features/home/infrastructure/infrastructure.dart';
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

  @override
  Future<MovieEntity> getMovieById(String id) async {
    final response = await dio.get('/movie/$id');
    if (response.statusCode != 200) throw Exception('Película no encontrada');
    if (response.data == null) throw Exception('Película no encontrada');

    final movieDB = MovieDetailsModel.fromJson(response.data);

    return MovieMapper.moviedbDetailsToEntity(movieDB);
  }

  @override
  Future<List<MovieEntity>> searchMovies(String query) async {
    if (query.isEmpty) return [];
    final response = await dio.get('/search/movie', queryParameters: {'query': query});
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<MovieEntity>> getSimilarMovies(int movieId) async {
    final response = await dio.get('/movie/$movieId/similar');
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<VideoEntity>> getYoutubeVideosById(int movieId) async {
    final response = await dio.get('/movie/$movieId/videos');
    final moviedbVideosResponse = MoviedbVideosResponseModel.fromJson(response.data);
    final videos = <VideoEntity>[];

    for (final video in moviedbVideosResponse.results) {
      if (video.site == 'YouTube') {
        videos.add(VideoMapper.moviedbVideoToEntity(video));
      }
    }

    return videos;
  }
}
