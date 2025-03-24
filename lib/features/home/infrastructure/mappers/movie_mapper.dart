import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:cinepedia_app/features/home/infrastructure/models/moviedb/movie_moviedb_model.dart';

class MovieMapper {
  static MovieEntity moviedbToEntity(MovieMoviedbModel movieMoviedbModel) => MovieEntity(
      adult: movieMoviedbModel.adult,
      backdropPath:
          movieMoviedbModel.backdropPath != '' ? 'https://image.tmdb.org/t/p/w500${movieMoviedbModel.backdropPath}' : 'https://cdn.displate.com/artwork/270x380/2022-04-15/7422bfe15b3ea7b5933dffd896e9c7f9_46003a1b7353dc7b5a02949bd074432a.jpg',
      genreIds: movieMoviedbModel.genreIds,
      id: movieMoviedbModel.id,
      originalLanguage: movieMoviedbModel.originalLanguage,
      originalTitle: movieMoviedbModel.originalTitle,
      overview: movieMoviedbModel.overview,
      popularity: movieMoviedbModel.popularity,
      posterPath: movieMoviedbModel.posterPath != '' ? 'https://image.tmdb.org/t/p/w500${movieMoviedbModel.posterPath}' : 'no-image',
      releaseDate: movieMoviedbModel.releaseDate,
      title: movieMoviedbModel.title,
      video: movieMoviedbModel.video,
      voteAverage: movieMoviedbModel.voteAverage,
      voteCount: movieMoviedbModel.voteCount);
}
