

import 'package:cinemapedia/config/database/database.dart';
import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:drift/drift.dart' as drift;

class DriftDatasource implements LocalStorageDatasource {

  final AppDatabase database;

  new({required this.database});

  @override
  Future<bool> isFavoriteMovie(int movieId) async {
    
    // Construir query
    final query = database.select(
      database.favoriteMovies
    )..where(
      (table) => table.movieId.equals(movieId)
    );

    // Ejecutar query
    final favoriteMovie = await query
      .getSingleOrNull();

    // Retornar valor
    return favoriteMovie != null;
  }

  @override
  Future<List<Movie>> loadFavoriteMovies({int limit = 10, int offset = 0}) async{
    
    // Query 
    final query = database.select(
      database.favoriteMovies
    )..limit(limit, offset: offset);

    final favoriteMovieRows = await 
      query.get();

    final movies = favoriteMovieRows.map(
      (row) => Movie(
        adult: false,
        backdropPath: row.backdropPath,
        genreIds: [],
        id: row.movieId,
        originalLanguage: "",
        originalTitle: row.originalTitle,
        overview: "",
        popularity: 0.0,
        posterPath: row.posterPath,
        releaseDate: DateTime.now(),
        title: row.title,
        video: false,
        voteAverage: row.voteAverage,
        voteCount: 0,
      )
    ).toList();

    return movies;
  }

  @override
  Future<void> toggleFavoriteMovie(Movie movie) async{
    
    final isFavorite = await isFavoriteMovie(
      movie.id
    );

    if( isFavorite ) {
      final deleteQuery = database.delete(
        database.favoriteMovies
      )..where(
        (table) => table.movieId.equals(movie.id)
      );

      await deleteQuery.go();
      return;
    }

    // Agregarla si no existe
    await database.into(
      database.favoriteMovies
    ).insert(
      // Guia para generar id incremental 
      FavoriteMoviesCompanion.insert(
        movieId: movie.id, 
        backdropPath: movie.backdropPath, 
        posterPath: movie.posterPath, 
        originalTitle: movie.originalTitle, 
        title: movie.title,
        voteAverage: drift.Value(
          movie.voteAverage
        )
      )
    );

  }

}