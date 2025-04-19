import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:cinepedia_app/config/helper/human_formats.dart';
import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:flutter/material.dart';

typedef SearchMovieCallback = Future<List<MovieEntity>> Function(String query);

class SearchMovieDelegate extends SearchDelegate<MovieEntity?> {
  final SearchMovieCallback searchMovies;
  List<MovieEntity> initialMovies;
  StreamController<List<MovieEntity>> debounceMovies = StreamController.broadcast();
  StreamController<bool> isLoadingStream = StreamController.broadcast();
  Timer? _debounceTimer;

  SearchMovieDelegate({required this.searchMovies, this.initialMovies = const []});

  void clearStreams() {
    _debounceTimer?.cancel();
    debounceMovies.close();
    isLoadingStream.close();
  }

  void _onQueryChanged(String query) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      isLoadingStream.add(true);
      final movies = await searchMovies(query);
      initialMovies = movies;
      debounceMovies.add(movies);
      isLoadingStream.add(false);
    });
  }

  Widget buildResultsAndSuggestions() => StreamBuilder(
        initialData: initialMovies,
        stream: debounceMovies.stream,
        builder: (_, AsyncSnapshot<List<MovieEntity>> snapshot) {
          final movies = snapshot.data ?? [];
          return ListView.builder(
            itemCount: movies.length,
            physics: const BouncingScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            shrinkWrap: true,
            padding: const EdgeInsets.all(10),
            itemBuilder: (_, index) => FadeInLeft(
                child: _MovieItem(
              movie: movies[index],
              onMovieSelected: (context, movie) {
                clearStreams();
                close(context, movie);
              },
            )),
          );
        },
      );

  @override
  String? get searchFieldLabel => 'Buscar película';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream,
        builder: (_, AsyncSnapshot<bool> snapshot) {
          if (snapshot.data ?? false) {
            return SpinPerfect(infinite: true, child: IconButton(onPressed: () {}, icon: Icon(Icons.refresh_rounded)));
          }
          return FadeIn(
            animate: query.isNotEmpty,
            child: IconButton(
              onPressed: () {
                query = '';
                _onQueryChanged('');
              },
              icon: Icon(Icons.clear_rounded),
            ),
          );
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(onPressed: () => close(context, null), icon: Icon(Icons.adaptive.arrow_back_rounded));
  }

  @override
  Widget buildResults(BuildContext context) {
    return buildResultsAndSuggestions();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    _onQueryChanged(query);
    return buildResultsAndSuggestions();
  }
}

class _MovieItem extends StatelessWidget {
  final MovieEntity movie;
  final void Function(BuildContext context, MovieEntity? movie) onMovieSelected;

  const _MovieItem({required this.movie, required this.onMovieSelected});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () => onMovieSelected(context, movie),
      child: FadeIn(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Row(
            children: [
              SizedBox(
                width: size * 0.2,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: FadeInImage(
                    height: 130,
                    fit: BoxFit.cover,
                    image: NetworkImage(movie.posterPath),
                    placeholder: const AssetImage('assets/loaders/bottle-loader.gif'),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: size * 0.6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(movie.title, style: textStyles.titleMedium),
                    (movie.overview.length > 100) ? Text('${movie.overview.substring(0, 100)}...') : Text(movie.overview),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(Icons.star_half_outlined, color: Colors.yellow.shade800),
                        const SizedBox(width: 5),
                        Text(HumanFormats.number(movie.popularity, 1), style: textStyles.bodyMedium!.copyWith(color: Colors.yellow.shade800)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
