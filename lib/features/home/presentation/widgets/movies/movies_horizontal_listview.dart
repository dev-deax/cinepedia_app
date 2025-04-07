import 'package:animate_do/animate_do.dart';
import 'package:cinepedia_app/config/helper/human_formats.dart';
import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MoviesHorizontalListview extends StatefulWidget {
  const MoviesHorizontalListview({
    super.key,
    required this.movies,
    this.title,
    this.subtitle,
    this.loadNextPage,
  });

  final List<MovieEntity> movies;
  final String? title;
  final String? subtitle;
  final VoidCallback? loadNextPage;

  @override
  State<MoviesHorizontalListview> createState() => _MoviesHorizontalListviewState();
}

class _MoviesHorizontalListviewState extends State<MoviesHorizontalListview> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (widget.loadNextPage == null) return;

      if (scrollController.position.pixels + 200 >= scrollController.position.maxScrollExtent) {
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 350,
        child: Column(
          children: [
            if (widget.title != null || widget.subtitle != null) _Title(title: widget.title, subtitle: widget.subtitle),
            Expanded(
              child: ListView.builder(
                controller: scrollController,
                scrollDirection: Axis.horizontal,
                itemCount: widget.movies.length,
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) => FadeInRight(child: _Slide(movie: widget.movies[index])),
              ),
            ),
          ],
        ));
  }
}

class _Slide extends StatelessWidget {
  const _Slide({
    required this.movie,
  });

  final MovieEntity movie;

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              movie.posterPath,
              width: 150,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress != null) {
                  return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary));
                }
                return GestureDetector(
                  onTap: () => context.push('/home/0/movie/${movie.id}'),
                  child: FadeIn(child: child),
                );
              },
            ),
          ),
          const SizedBox(height: 5),
          Text(movie.title, maxLines: 2, style: textStyles.bodySmall),
          SizedBox(
            width: 150,
            child: Row(
              children: [
                Icon(Icons.star, size: 15, color: Colors.yellow.shade800),
                const SizedBox(width: 3),
                Text('${movie.voteAverage}', style: textStyles.bodySmall!.copyWith(color: Colors.yellow.shade800)),
                const Spacer(),
                Text(HumanFormats.number(movie.popularity), style: textStyles.bodySmall),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({
    this.title,
    this.subtitle,
  });

  final String? title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 10),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          if (title != null) Text(title ?? '', style: Theme.of(context).textTheme.titleLarge),
          const Spacer(),
          if (subtitle != null) FilledButton.tonal(onPressed: () {}, style: const ButtonStyle(visualDensity: VisualDensity.compact), child: Text(subtitle ?? '')),
        ],
      ),
    );
  }
}
