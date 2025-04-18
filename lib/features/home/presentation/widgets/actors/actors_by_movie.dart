import 'package:cinepedia_app/features/home/domain/entities/actor_entity.dart';
import 'package:cinepedia_app/features/home/presentation/providers/actors/actors_by_movie_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ActorsByMovie extends ConsumerWidget {
  const ActorsByMovie({super.key, required this.movieId});

  final int movieId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actors = ref.watch(actorsByMovieProvider.select((state) => state[movieId.toString()]));

    return actors == null
        ? Container(
            height: 100,
            margin: const EdgeInsets.only(bottom: 50),
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          )
        : _Cast(actors: actors);
  }
}

class _Cast extends StatelessWidget {
  const _Cast({required this.actors});

  final List<ActorEntity> actors;

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    return SizedBox(
      height: 300,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: actors.length,
        itemBuilder: (context, index) {
          final actor = actors[index];
          return Container(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: FadeInImage(
                    height: 180,
                    width: 135,
                    fit: BoxFit.cover,
                    placeholder: const AssetImage('assets/loaders/bottle-loader.gif'),
                    image: NetworkImage(actor.profilePath),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  actor.name,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: textStyles.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Text(
                  actor.character ?? '',
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: textStyles.bodySmall!.copyWith(fontWeight: FontWeight.bold),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
