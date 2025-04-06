import 'package:cinepedia_app/features/home/domain/entities/actor_entity.dart';
import 'package:cinepedia_app/features/home/infrastructure/models/moviedb/credits_response_model.dart';

class ActorMapper {
  static ActorEntity castToEntity(CastModel cast) => ActorEntity(
        id: cast.id,
        name: cast.name,
        profilePath: cast.profilePath != null ? 'https://image.tmdb.org/t/p/w500${cast.profilePath}' : 'https://cdn.displate.com/artwork/270x380/2022-04-15/7422bfe15b3ea7b5933dffd896e9c7f9_46003a1b7353dc7b5a02949bd074432a.jpg',
        character: cast.character,
      );
}
