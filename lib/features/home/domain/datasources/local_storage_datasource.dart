import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';

abstract class LocalStorageDatasource {
  Future<void> toggleFavorite(MovieEntity movie);
  Future<bool> isFavorite(int id);
  Future<List<MovieEntity>> getFavoriteMovies({int limit = 20, int offset = 0});
}
