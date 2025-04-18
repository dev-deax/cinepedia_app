import 'dart:async';

import 'package:cinepedia_app/features/home/domain/domain.dart';

abstract class MoviesDatasource {
  Future<List<MovieEntity>> getNowPlaying({int page = 1});
  Future<List<MovieEntity>> getPopular({int page = 1});
  Future<List<MovieEntity>> getUpcoming({int page = 1});
  Future<List<MovieEntity>> getTopRated({int page = 1});
  Future<MovieEntity> getMovieById(String id);
  Future<List<MovieEntity>> searchMovies(String query);
  Future<List<MovieEntity>> getSimilarMovies(int movieId);
  Future<List<VideoEntity>> getYoutubeVideosById(int movieId);
}
