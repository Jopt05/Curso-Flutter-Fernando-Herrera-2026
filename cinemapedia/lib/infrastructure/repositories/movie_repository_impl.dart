

import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/movies_repository.dart';

class MovieRepositoryImpl implements MoviesRepository {

  final MoviesDatasource movieDbDatasource;

  new(this.movieDbDatasource);

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) {
    
    return movieDbDatasource.getNowPlaying(
      page: 1
    );

  }

}