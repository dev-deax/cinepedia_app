import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';

abstract class LocalStorageRepository {
  Future<void> toggleFavorite(MovieEntity movie);
  Future<bool> isFavorite(int id);
  Future<List<MovieEntity>> getFavoriteMovies({int limit = 10, int offset = 0});
}
