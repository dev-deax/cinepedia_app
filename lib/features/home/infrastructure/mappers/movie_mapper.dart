import 'package:cinepedia_app/features/home/domain/entities/movie_entity.dart';
import 'package:cinepedia_app/features/home/infrastructure/infrastructure.dart';

class MovieMapper {
  static MovieEntity moviedbToEntity(MovieMoviedbModel movieMoviedbModel) => MovieEntity(
      adult: movieMoviedbModel.adult,
      backdropPath:
          movieMoviedbModel.backdropPath != '' ? 'https://image.tmdb.org/t/p/w500${movieMoviedbModel.backdropPath}' : 'https://cdn.displate.com/artwork/270x380/2022-04-15/7422bfe15b3ea7b5933dffd896e9c7f9_46003a1b7353dc7b5a02949bd074432a.jpg',
      genreIds: movieMoviedbModel.genreIds.map((e) => e.toString()).toList(),
      id: movieMoviedbModel.id,
      originalLanguage: movieMoviedbModel.originalLanguage,
      originalTitle: movieMoviedbModel.originalTitle,
      overview: movieMoviedbModel.overview,
      popularity: movieMoviedbModel.popularity,
      posterPath: movieMoviedbModel.posterPath != '' ? 'https://image.tmdb.org/t/p/w500${movieMoviedbModel.posterPath}' : 'https://cdn.displate.com/artwork/270x380/2022-04-15/7422bfe15b3ea7b5933dffd896e9c7f9_46003a1b7353dc7b5a02949bd074432a.jpg',
      releaseDate: DateTime.parse(movieMoviedbModel.releaseDate),
      title: movieMoviedbModel.title,
      video: movieMoviedbModel.video,
      voteAverage: movieMoviedbModel.voteAverage,
      voteCount: movieMoviedbModel.voteCount);

  static MovieEntity moviedbDetailsToEntity(MovieDetailsModel moviedbDetails) => MovieEntity(
        adult: moviedbDetails.adult,
        backdropPath: moviedbDetails.backdropPath != '' ? 'https://image.tmdb.org/t/p/w500${moviedbDetails.backdropPath}' : 'https://cdn.displate.com/artwork/270x380/2022-04-15/7422bfe15b3ea7b5933dffd896e9c7f9_46003a1b7353dc7b5a02949bd074432a.jpg',
        genreIds: moviedbDetails.genres.map((e) => e.name).toList(),
        id: moviedbDetails.id,
        originalLanguage: moviedbDetails.originalLanguage,
        originalTitle: moviedbDetails.originalTitle,
        overview: moviedbDetails.overview,
        popularity: moviedbDetails.popularity,
        posterPath: moviedbDetails.posterPath != '' ? 'https://image.tmdb.org/t/p/w500${moviedbDetails.posterPath}' : 'https://cdn.displate.com/artwork/270x380/2022-04-15/7422bfe15b3ea7b5933dffd896e9c7f9_46003a1b7353dc7b5a02949bd074432a.jpg',
        releaseDate: DateTime.parse(moviedbDetails.releaseDate),
        title: moviedbDetails.title,
        video: moviedbDetails.video,
        voteAverage: moviedbDetails.voteAverage,
        voteCount: moviedbDetails.voteCount,
      );
}
