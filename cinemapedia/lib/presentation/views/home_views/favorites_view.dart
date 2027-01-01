import 'package:cinemapedia/presentation/storage/favorite_movies_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_masonry.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesView extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<FavoritesView> createState() => _FavoritesViewState();
}

class _FavoritesViewState extends ConsumerState<FavoritesView> {

  @override
  void initState() { 
    super.initState();
    
    print('Favorites view');
    ref.read(
      favoriteMoviesProvider.notifier
    ).loadNextPage();

  }

  @override
  Widget build(BuildContext context) {

    final favoriteMovies = ref.watch(
      favoriteMoviesProvider
    );

    final movieList = favoriteMovies
      .values
      .toList();

    return Scaffold(
      body: MovieMasonry(
        movies: movieList,
        loadNextPage: ref.read(
            favoriteMoviesProvider.notifier
          ).loadNextPage,
      )
    );
  }
}