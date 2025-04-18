import 'package:cinepedia_app/features/home/presentation/providers/movies/movies_repository_provider.dart';
import 'package:cinepedia_app/features/home/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final similarMoviesProvider = FutureProvider.family((ref, int movieId) {
  final movieRepository = ref.watch(movieRepositoryProvider);
  return movieRepository.getSimilarMovies(movieId);
});

class SimilarMovies extends ConsumerWidget {
  final int movieId;

  const SimilarMovies({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final similarMoviesFuture = ref.watch(similarMoviesProvider(movieId));
    return similarMoviesFuture.when(
      data: (movies) => Container(
        margin: const EdgeInsetsDirectional.only(bottom: 50),
        child: MoviesHorizontalListview(title: 'Recomendaciones', movies: movies),
      ),
      error: (_, __) => const Center(
          child: Padding(
        padding: EdgeInsetsDirectional.only(bottom: 50),
        child: Text('No se pudo cargar películas similares'),
      )),
      loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }
}
