import 'package:cinepedia_app/features/home/presentation/providers/providers.dart';
import 'package:cinepedia_app/features/home/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _HomeView(),
      bottomNavigationBar: CustomNavigationBar(),
    );
  }
}

class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  ConsumerState<_HomeView> createState() => __HomeViewState();
}

class __HomeViewState extends ConsumerState<_HomeView> {
  @override
  void initState() {
    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
    ref.read(popularMoviesProvider.notifier).loadNextPage();
    ref.read(upcomingMoviesProvider.notifier).loadNextPage();
    ref.read(topRatedMoviesProvider.notifier).loadNextPage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(initialLoadingProvider);

    if (isLoading) return const FullScreenLoader();

    final listMoviesSlideshow = ref.watch(moviesSlideshowProvider);

    final listMovies = ref.watch(nowPlayingMoviesProvider);
    final listPopularMovies = ref.watch(popularMoviesProvider);
    final listUpcomingMovies = ref.watch(upcomingMoviesProvider);
    final listTopRatedMovies = ref.watch(topRatedMoviesProvider);

    return CustomScrollView(slivers: [
      const SliverAppBar(
        floating: true,
        flexibleSpace: FlexibleSpaceBar(
          titlePadding: EdgeInsets.all(0),
          title: CustomAppBar(),
        ),
      ),
      SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
        return Column(
          children: [
            MoviesSlideshow(movies: listMoviesSlideshow),
            MoviesHorizontalListview(
              movies: listMovies,
              title: 'En cines',
              subtitle: 'Lunes 20',
              loadNextPage: () => ref.read(nowPlayingMoviesProvider.notifier).loadNextPage(),
            ),
            MoviesHorizontalListview(
              movies: listUpcomingMovies,
              title: 'Próximamente',
              subtitle: 'En este mes',
              loadNextPage: () => ref.read(upcomingMoviesProvider.notifier).loadNextPage(),
            ),
            MoviesHorizontalListview(
              movies: listPopularMovies,
              title: 'Populares',
              loadNextPage: () => ref.read(popularMoviesProvider.notifier).loadNextPage(),
            ),
            MoviesHorizontalListview(
              movies: listTopRatedMovies,
              title: 'Mejor valoradas',
              subtitle: 'Desde siempre',
              loadNextPage: () => ref.read(topRatedMoviesProvider.notifier).loadNextPage(),
            ),
            const SizedBox(height: 10),
          ],
        );
      }, childCount: 1)),
    ]);
  }
}
