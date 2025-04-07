import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:cinepedia_app/features/home/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchMoviesProvider = StateNotifierProvider<SearchMoviesNotifier, List<MovieEntity>>((ref) {
  final searchMovies = ref.watch(movieRepositoryProvider).searchMovies;
  return SearchMoviesNotifier(searchMovies: searchMovies, ref: ref);
});

typedef SearchMoviesCallback = Future<List<MovieEntity>> Function(String query);

class SearchMoviesNotifier extends StateNotifier<List<MovieEntity>> {
  final SearchMoviesCallback searchMovies;
  final Ref ref;

  SearchMoviesNotifier({
    required this.searchMovies,
    required this.ref,
  }) : super([]);

  Future<List<MovieEntity>> searchMoviesByQuery(String query) async {
    final movies = await searchMovies(query);
    ref.read(searchQueryProvider.notifier).update((state) => query);
    state = movies;
    return movies;
  }
}
