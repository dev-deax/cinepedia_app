import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:cinepedia_app/features/home/presentation/delegates/search_movie_delegate.dart';
import 'package:cinepedia_app/features/home/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends ConsumerWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    return SafeArea(
        bottom: false,
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Icon(Icons.movie_outlined, color: color.primary),
                  const SizedBox(width: 5),
                  Text('CinePedia', style: textStyle.titleMedium),
                  const Spacer(),
                  IconButton(
                      onPressed: () {
                        final searchMovies = ref.read(searchMoviesProvider);
                        final searchQuery = ref.read(searchQueryProvider);
                        showSearch<MovieEntity?>(
                          context: context,
                          query: searchQuery,
                          delegate: SearchMovieDelegate(
                            initialMovies: searchMovies,
                            searchMovies: ref.read(searchMoviesProvider.notifier).searchMoviesByQuery,
                          ),
                        ).then((searchMovies) => searchMovies != null && context.mounted ? context.push('/home/0/movie/${searchMovies.id}') : null);
                      },
                      icon: Icon(Icons.search, color: color.primary)),
                ],
              ),
            )));
  }
}
