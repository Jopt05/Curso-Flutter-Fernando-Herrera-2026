import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/credits_response.dart';

class ActorMapper {
  static Actor castToEntity( Cast cast ) =>
      Actor(
        id: cast.id, 
        name: cast.name, 
        profilePath: (cast.profilePath != '')
        ? 'https://image.tmdb.org/t/p/w600_and_h900_face/${cast.profilePath}.jpg'
        : 'no-poster',
        character: cast.character
      );
}
