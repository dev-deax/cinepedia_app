import 'package:cinepedia_app/features/home/domain/datasources/local_storage_datasource.dart';
import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:cinepedia_app/features/home/domain/repositories/local_storage_repository.dart';

class LocalStorageRepositoryImpl implements LocalStorageRepository {
  final LocalStorageDatasource localStorageDatasource;

  LocalStorageRepositoryImpl({required this.localStorageDatasource});

  @override
  Future<List<MovieEntity>> getFavoriteMovies({int limit = 10, int offset = 0}) {
    return localStorageDatasource.getFavoriteMovies(limit: limit, offset: offset);
  }

  @override
  Future<bool> isFavorite(int id) {
    return localStorageDatasource.isFavorite(id);
  }

  @override
  Future<void> toggleFavorite(MovieEntity movie) {
    return localStorageDatasource.toggleFavorite(movie);
  }
}
