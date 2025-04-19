import 'package:cinepedia_app/features/home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class FavoritesView extends ConsumerStatefulWidget {
  const FavoritesView({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends ConsumerState<FavoritesView> with AutomaticKeepAliveClientMixin {
  bool isLoading = false;
  bool isLastPage = false;

  @override
  void initState() {
    super.initState();
    loadNextPage();
  }

  Future<void> loadNextPage() async {
    if (isLoading || isLastPage) return;
    isLoading = true;
    final favoritesMovies = await ref.read(favoritesMoviesProvider.notifier).loadNextPage();
    isLoading = false;
    if (favoritesMovies.isEmpty) {
      isLastPage = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final favoritesMovies = ref.watch(favoritesMoviesProvider.select((state) => state.values.toList()));

    if (favoritesMovies.isEmpty) {
      final color = Theme.of(context).colorScheme;
      final textTheme = Theme.of(context).textTheme;
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 100, color: color.primary),
            Text('Ohhh noooo!!!', style: textTheme.titleLarge),
            Text('No tienes películas favoritas', style: textTheme.bodyMedium),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.push('/home/0'),
              child: const Text('Agrega películas a tus favoritos'),
            ),
          ],
        ),
      );
    }

    return MoviesMasonry(
      movies: favoritesMovies,
      loadNextPage: loadNextPage,
    );
  }

  @override
  bool get wantKeepAlive => true;
}
