import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:cinemapedia/presentation/providers/search/search_movies_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppbar extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    final movieRepository = ref.read(
      movieRepositoryProvider
    );

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(
          horizontal: 10
        ),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [

              Icon(
                Icons.movie_outlined,
                color: colors.primary,
              ),
              SizedBox(
                width: 5,
              ),
              Text(
                'Cinemapedia',
                style: titleStyle,
              ),

              Spacer(),

              IconButton(
                onPressed: () {                          
                  final searchQuery = ref.read(
                    searchQueryProvider
                  );
                  final searchedMovies = ref.read(
                    searchedMoviesProvider
                  );

                  final movie = showSearch<Movie?>(
                    query: searchQuery,
                    context: context,
                    delegate: SearchMovieDelegate(
                      initialMovies: searchedMovies,
                      searchMovies: ref.read(
                        searchedMoviesProvider.notifier
                      ).searchMoviesByQuery
                    )
                  ).then((movie) {

                    if( movie == null ) return;

                    context.push(
                      '/movie/${movie.id}'
                    );

                  });
                  
                },
                icon: Icon(
                  Icons.search
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}