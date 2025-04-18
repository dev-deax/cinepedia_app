import 'package:cinepedia_app/features/home/domain/datasources/local_storage_datasource.dart';
import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class IsarDatasource implements LocalStorageDatasource {
  late Future<Isar> db;

  IsarDatasource() {
    db = openDb();
  }

  Future<Isar> openDb() async {
    if (Isar.instanceNames.isEmpty) {
      final directory = await getApplicationDocumentsDirectory();
      return await Isar.open(
        [MovieEntitySchema],
        inspector: true,
        directory: directory.path,
      );
    }
    return Future.value(Isar.getInstance());
  }

  @override
  Future<void> toggleFavorite(MovieEntity movie) async {
    final isar = await db;
    final favorite = await isar.movieEntitys.filter().idEqualTo(movie.id).findFirst();
    if (favorite != null) {
      isar.writeTxnSync(() => isar.movieEntitys.deleteSync(favorite.isarId!));
    } else {
      isar.writeTxnSync(() => isar.movieEntitys.putSync(movie));
    }
  }

  @override
  Future<List<MovieEntity>> getFavoriteMovies({int limit = 20, int offset = 0}) async {
    final isar = await db;
    final movies = await isar.movieEntitys.where().offset(offset).limit(limit).findAll();
    return movies;
  }

  @override
  Future<bool> isFavorite(int id) async {
    final isar = await db;
    final movie = await isar.movieEntitys.filter().idEqualTo(id).findFirst();
    return movie != null;
  }
}
