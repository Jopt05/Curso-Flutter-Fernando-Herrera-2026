import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/actors_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_info_provider.dart';
import 'package:cinemapedia/presentation/storage/favorite_movies_provider.dart';
import 'package:cinemapedia/presentation/storage/is_favorite_movie_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class MovieScreen extends ConsumerStatefulWidget {

  static const name = 'movie_screen';

  final String movieId;

  const new({super.key, required this.movieId});

  @override
  _MovieScreenState createState() => _MovieScreenState();
}

class _MovieScreenState extends ConsumerState<MovieScreen> {

  @override
  void initState() { 
    super.initState();
    
    ref.read(
      movieInfoProvider.notifier
    ).loadMovie(
      widget.movieId
    );
    ref.read(
      actorsByMovieProvider.notifier
    ).loadActors(
      widget.movieId
    );
  }

  @override
  Widget build(BuildContext context) {

    final movie = ref.watch(
      movieInfoProvider
    )[widget.movieId];

    if( movie == null ) {
      return Center(
        child: CircularProgressIndicator(
          strokeWidth: 2,
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
          physics: ClampingScrollPhysics(),
          slivers: [
      
            _CustomSliverAppBar(
              movie: movie,
            ),
      
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _MovieDetails(
                    movie: movie,
                  );
                },
                childCount: 1
              ),
            ),
      
          ],
      ),
    );
  }
}

class _CustomSliverAppBar extends ConsumerWidget {

  final Movie movie;

  const new({super.key, required this.movie});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final deviceSize = MediaQuery.of(context).size;
    final favoriteProvider = ref.read(
      favoriteMoviesProvider.notifier
    );

    final isFavoriteFuture = ref.watch(
      isFavoriteMovieProvider(movie.id)
    );

    return SliverAppBar(

      actions: [

        IconButton(
          onPressed: () async {
            
            await favoriteProvider.toggleFavoriteMovie(
              movie
            );

            ref.invalidate(
              isFavoriteMovieProvider(
                movie.id
              )
            );

          },
          icon: isFavoriteFuture.when(
            data: (isFavorite) => isFavorite
              ? Icon( Icons.favorite, color: Colors.red )
              : Icon( Icons.favorite_outline ), 
            error: (_, _) {
              return throw Exception('Error al carga el estado');
            }, 
            loading: () => CircularProgressIndicator(
              strokeWidth: 2,
            )
          ),
        )

      ],

      backgroundColor: Colors.black,
      expandedHeight: deviceSize.height * 0.7,
      foregroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 5
        ),
        title: Text(
          movie.title,
          style: TextStyle(
            fontSize: 20,
            color: Colors.white
          ),
        ),
        background: Stack(
          children: [

            SizedBox.expand(
              child: Image.network(
                movie.posterPath,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black87
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [
                      0.7,
                      1.0
                    ]
                  )
                ),
              ),
            ),

            // Sombra favoritos 
            SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black87,
                      Colors.transparent,
                    ],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    stops: [
                      0.0,
                      0.4
                    ]
                  )
                ),
              ),
            ),
            

            SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black87
                    ],
                    begin: Alignment.bottomRight,
                    end: Alignment.topLeft,
                    stops: [
                      0.7,
                      1.0
                    ]
                  )
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

class _MovieDetails extends StatelessWidget {

  final Movie movie;

  const new({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
    final textStyles = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Padding(
          padding: EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  movie.posterPath,
                  width: size.width * 0.3,
                ),
              ),

              SizedBox(
                width: 10,
              ),

              SizedBox(
                width: (size.width - 40) * 0.7,
                child: Column(
                  children: [
                    Text(
                      movie.title,
                      style: textStyles.titleLarge,
                    ),
                    Text(
                      movie.overview,
                      style: textStyles.bodyMedium,
                    )
                  ],
                ),
              ),

            ],
          ),
        ),

        Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: Wrap(
            children: [
              ...movie.genreIds.map(
                (genre) => Container(
                  margin: EdgeInsets.only(
                    right: 10
                  ),
                  child: Chip(
                    label: Text(
                      genre
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(20)
                    ),
                  ),
                )
              )
            ],
          ),
        ),

        _ActorsByMovie(movieId: movie.id.toString()),

        SizedBox(
          height: 200,
        )

      ],
    );
  }
}

class _ActorsByMovie extends ConsumerWidget {

  final String movieId;

  const new({super.key, required this.movieId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final actorsByMovie = ref.watch(
      actorsByMovieProvider
    );

    if( actorsByMovie[movieId] == null ) {
      return CircularProgressIndicator(
        strokeWidth: 2,
      );
    }

    final actors = actorsByMovie[movieId]!;

    return SizedBox(
      height: 300,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: actors.length,
        itemBuilder: (context, index) {
          final actor = actors[index];

          return Container(
            padding: EdgeInsets.all(
              8
            ),
            width: 135,
            child: Column(
              children: [

                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(20),
                  child: Image.network(
                    actor.profilePath,
                    height: 180,
                    width: 135,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(
                  height: 5,
                ),

                Text(
                  actor.name,
                  maxLines: 2,
                ),
                Text(
                  actor.character ?? '',
                  maxLines: 2,
                )

              ],
            ),
          );

        },
      ),
    );
  }
}