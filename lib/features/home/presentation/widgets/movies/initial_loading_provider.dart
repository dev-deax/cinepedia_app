import 'package:cinepedia_app/features/home/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final initialLoadingProvider = Provider<bool>((ref) {
  final stepMovies = ref.watch(nowPlayingMoviesProvider).isEmpty;
  final stepPopularMovies = ref.watch(popularMoviesProvider).isEmpty;
  final stepUpcomingMovies = ref.watch(upcomingMoviesProvider).isEmpty;
  final stepTopRatedMovies = ref.watch(topRatedMoviesProvider).isEmpty;

  if (stepMovies || stepPopularMovies || stepUpcomingMovies || stepTopRatedMovies) return true;

  return false;
});
