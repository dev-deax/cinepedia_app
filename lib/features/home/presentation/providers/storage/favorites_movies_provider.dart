import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:cinepedia_app/features/home/domain/repositories/local_storage_repository.dart';
import 'package:cinepedia_app/features/home/presentation/providers/storage/local_storage_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final favoritesMoviesProvider = StateNotifierProvider<StorageFavoritesMoviesNotifier, Map<int, MovieEntity>>((ref) {
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);
  return StorageFavoritesMoviesNotifier(localStorageRepository: localStorageRepository);
});

class StorageFavoritesMoviesNotifier extends StateNotifier<Map<int, MovieEntity>> {
  StorageFavoritesMoviesNotifier({
    required this.localStorageRepository,
  }) : super({});
  int page = 0;
  final LocalStorageRepository localStorageRepository;

  Future<List<MovieEntity>> loadNextPage() async {
    final favoritesMovies = await localStorageRepository.getFavoriteMovies(offset: page * 10, limit: 20);
    page++;

    final newFavoritesMovies = <int, MovieEntity>{};

    for (final movie in favoritesMovies) {
      newFavoritesMovies[movie.id] = movie;
    }

    state = {
      ...state,
      ...newFavoritesMovies,
    };
    return favoritesMovies;
  }

  Future<void> toggleFavorite(MovieEntity movie) async {
    await localStorageRepository.toggleFavorite(movie);

    final isFavorite = state[movie.id] != null;

    if (isFavorite) {
      state.remove(movie.id);
      state = {...state};
    } else {
      state = {
        ...state,
        movie.id: movie,
      };
    }
  }
}
