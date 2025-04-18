import 'package:cinepedia_app/features/home/domain/domain.dart';

class MovieRepositoryImpl implements MoviesRepository {
  final MoviesDatasource moviesDatasource;

  MovieRepositoryImpl(this.moviesDatasource);

  @override
  Future<List<MovieEntity>> getNowPlaying({int page = 1}) {
    return moviesDatasource.getNowPlaying(page: page);
  }

  @override
  Future<List<MovieEntity>> getPopular({int page = 1}) {
    return moviesDatasource.getPopular(page: page);
  }

  @override
  Future<List<MovieEntity>> getTopRated({int page = 1}) {
    return moviesDatasource.getTopRated(page: page);
  }

  @override
  Future<List<MovieEntity>> getUpcoming({int page = 1}) {
    return moviesDatasource.getUpcoming(page: page);
  }

  @override
  Future<MovieEntity> getMovieById(String id) {
    return moviesDatasource.getMovieById(id);
  }

  @override
  Future<List<MovieEntity>> searchMovies(String query) {
    return moviesDatasource.searchMovies(query);
  }

  @override
  Future<List<MovieEntity>> getSimilarMovies(int movieId) {
    return moviesDatasource.getSimilarMovies(movieId);
  }

  @override
  Future<List<VideoEntity>> getYoutubeVideosById(int movieId) {
    return moviesDatasource.getYoutubeVideosById(movieId);
  }
}
