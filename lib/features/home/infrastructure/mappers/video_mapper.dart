import 'package:cinepedia_app/features/home/domain/entities/video_entity.dart';
import 'package:cinepedia_app/features/home/infrastructure/models/moviedb/moviedb_videos_model.dart';

 class VideoMapper {
 
   static moviedbVideoToEntity( ResultModel moviedbVideo ) => VideoEntity(
     id: moviedbVideo.id, 
     name: moviedbVideo.name, 
     youtubeKey: moviedbVideo.key,
     publishedAt: moviedbVideo.publishedAt,
   );
 
 
 }