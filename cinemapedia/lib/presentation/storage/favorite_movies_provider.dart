

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/local_storage_repository.dart';
import 'package:cinemapedia/presentation/storage/local_storage_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final favoriteMoviesProvider = StateNotifierProvider(
  (ref) {

    final localStorageRepository = ref.watch( 
      localStorageRepositoryProvider
    );

    return StorageMoviesNotifier(
      localStorageRepository: localStorageRepository
    );
  
});

class StorageMoviesNotifier extends StateNotifier<Map<int, Movie>> {

  int page = 0;
  final LocalStorageRepository localStorageRepository;

  new({
    required this.localStorageRepository
  }):super({}) ;

  Future<List<Movie>> loadNextPage() async {

    print('Provider');

    final movies = await localStorageRepository
      .loadFavoriteMovies(
        limit: 15,
        offset: page * 10
      );
    
    page++;

    final tempMovies = <int, Movie>{};

    for( final movie in movies ) {
      tempMovies[movie.id] = movie;
    }

    state = {
        ...state,
        ...tempMovies
    };

    return movies;
  }

  Future<void> toggleFavoriteMovie(Movie movie) async {

    final isFavorite = await localStorageRepository
      .isFavoriteMovie(movie.id);

    // Remover o agregar película a db
    await localStorageRepository.toggleFavoriteMovie(
      movie
    );

    // Remover pelicula de state 
    if( isFavorite ) {

      state.remove(movie.id);
      state = {
        ...state
      };
      return;
    }

    state = {
      ...state,
      movie.id: movie
    };

  }
}