import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/movie_details.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/movie_moviedb.dart';

class MovieMapper {
  static Movie movieDbToEntity(MovieMovieDB moviedb) => Movie(
    adult: moviedb.adult,
    backdropPath: (moviedb.backdropPath != '')
        ? 'https://image.tmdb.org/t/p/w600_and_h900_face/${moviedb.backdropPath}.jpg'
        : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQA6ySfS7gSZrmCZf9W068rsc8ZZkccy2j9SNM0X8fQVrdfSHlicnhlyhfB&s=10',
    genreIds: moviedb.genreIds.map((e) => e.toString()).toList(),
    id: moviedb.id,
    originalLanguage: moviedb.originalLanguage,
    originalTitle: moviedb.originalTitle,
    overview: moviedb.overview,
    popularity: moviedb.popularity,
    posterPath: (moviedb.posterPath != '')
        ? 'https://image.tmdb.org/t/p/w600_and_h900_face/${moviedb.posterPath}.jpg'
        : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQA6ySfS7gSZrmCZf9W068rsc8ZZkccy2j9SNM0X8fQVrdfSHlicnhlyhfB&s=10',
    releaseDate: moviedb.releaseDate != null
      ? moviedb.releaseDate!
      : DateTime.now(),
    title: moviedb.title,
    video: moviedb.video,
    voteAverage: moviedb.voteAverage,
    voteCount: moviedb.voteCount,
  );

  static Movie movieDetailsToEntity(
    MovieDetailsResponse moviedb,
  ) => Movie(
    adult: moviedb.adult,
    backdropPath: (moviedb.backdropPath != '')
        ? 'https://image.tmdb.org/t/p/w600_and_h900_face/${moviedb.backdropPath}.jpg'
        : 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQA6ySfS7gSZrmCZf9W068rsc8ZZkccy2j9SNM0X8fQVrdfSHlicnhlyhfB&s=10',
    genreIds: moviedb.genres.map((e) => e.name).toList(),
    id: moviedb.id,
    originalLanguage: moviedb.originalLanguage,
    originalTitle: moviedb.originalTitle,
    overview: moviedb.overview,
    popularity: moviedb.popularity,
    posterPath: (moviedb.posterPath != '')
        ? 'https://image.tmdb.org/t/p/w600_and_h900_face/${moviedb.posterPath}.jpg'
        : 'no-poster',
    releaseDate: moviedb.releaseDate,
    title: moviedb.title,
    video: moviedb.video,
    voteAverage: moviedb.voteAverage,
    voteCount: moviedb.voteCount,
  );
}
