import 'package:cinemapedia/presentation/providers/movies/initial_loading_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:cinemapedia/presentation/widgets/movies/movie_horizontal_listview.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_slideshow.dart';
import 'package:cinemapedia/presentation/widgets/shared/custom_appbar.dart';
import 'package:cinemapedia/presentation/widgets/shared/custom_bottom_navigationbar.dart';
import 'package:cinemapedia/presentation/widgets/shared/full_screen_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {

  static const name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _HomeView(),
      bottomNavigationBar: CustomBottomNavigationbar(),
    );
  }
}

class _HomeView extends ConsumerStatefulWidget {

  const new({
    super.key,
  });

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<_HomeView> {

  @override
  void initState() { 
    super.initState();
    
    final movies = ref.read(
      nowPlayingMoviesProvider.notifier
    ).loadNextPage();

    ref.read(
      popularMoviesProvider.notifier
    ).loadNextPage();
    ref.read(
      upComingMoviesProvider.notifier
    ).loadNextPage();
    ref.read(
      topRatedMoviesProvider.notifier
    ).loadNextPage();

  }

  @override
  Widget build(BuildContext context) {

    final nowPlayingMovies = ref.watch(
      nowPlayingMoviesProvider
    );
    final popularMovies = ref.watch(
      popularMoviesProvider
    );
    final topRatedMovies = ref.watch(
      topRatedMoviesProvider
    );
    final upComingMovies = ref.watch(
      upComingMoviesProvider
    );

    final isLoadingInitial = ref.watch(
      initialLoadingProvider
    );
    

    if( isLoadingInitial ) {
      return FullScreenLoader();
    }

    return CustomScrollView(
      slivers: [

        SliverAppBar(
          floating: true,
          flexibleSpace: FlexibleSpaceBar(
            title: CustomAppbar(),
            titlePadding: EdgeInsets.all(0),
          ),
          // backgroundColor: Colors.red,
        ),

        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              
              return Column(
                children: [
                  
                  MoviesSlideshow(
                    movies: nowPlayingMovies,
                  ),

                  MovieHorizontalListview(
                    movies: nowPlayingMovies,
                    title: 'En cines',
                    subtitle: 'Ver ahora',
                    loadNextPage: () {

                      ref.read(
                        nowPlayingMoviesProvider.notifier
                      ).loadNextPage();

                    },
                  ),
                  MovieHorizontalListview(
                    movies: popularMovies,
                    title: 'Populares',
                    // subtitle: 'Ver ahora',
                    loadNextPage: () {

                      ref.read(
                        popularMoviesProvider.notifier
                      ).loadNextPage();

                    },
                  ),
                  MovieHorizontalListview(
                    movies: topRatedMovies,
                    title: 'Mejores calificadas',
                    subtitle: 'Siempre',
                    loadNextPage: () {

                      ref.read(
                        topRatedMoviesProvider.notifier
                      ).loadNextPage();

                    },
                  ),

                  MovieHorizontalListview(
                    movies: upComingMovies,
                    title: 'Por venir',
                    subtitle: 'Pronto',
                    loadNextPage: () {

                      ref.read(
                        upComingMoviesProvider.notifier
                      ).loadNextPage();

                    },
                  ),

                  SizedBox(
                    height: 50,
                  )

                  
                ],
              );

            },
            childCount: 1
          ),
        )

      ]
    );
  }
}