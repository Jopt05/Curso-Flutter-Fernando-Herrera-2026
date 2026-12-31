

import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/movies_repository.dart';

class MovieRepositoryImpl implements MoviesRepository {

  final MoviesDatasource movieDbDatasource;

  new(this.movieDbDatasource);

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) {
    
    return movieDbDatasource.getNowPlaying(
      page: page
    );

  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) {
    return movieDbDatasource.getPopular(
      page: page
    );
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) {
    return movieDbDatasource.getTopRated(
      page: page
    );
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) {
    return movieDbDatasource.getUpcoming(
      page: page
    );
  }

  @override
  Future<Movie> getMovieById(String id) {
    return movieDbDatasource.getMovieById(
      id
    );
  }

  @override
  Future<List<Movie>> searchMovies(String query) {
    return movieDbDatasource.searchMovies(
      query
    );
  }

}