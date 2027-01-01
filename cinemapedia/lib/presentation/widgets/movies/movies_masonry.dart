import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';

class MovieMasonry extends StatefulWidget {
  final List<Movie> movies;
  final Future<List<Movie>> Function()? loadNextPage;

  const new({super.key, required this.movies, this.loadNextPage});

  @override
  State<MovieMasonry> createState() => _MovieMasonryState();
}

class _MovieMasonryState extends State<MovieMasonry> {

  bool isLastPage = false;
  bool isLoading = false;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if( _scrollController.position.pixels + 200 
        >= _scrollController.position.maxScrollExtent ) {
          loadNextPageMovies();

      }

    });
  }

  @override
  void dispose() { 
    _scrollController.dispose();
    super.dispose();
  }

  void loadNextPageMovies() async {
    if( isLoading || isLastPage ) return;

    if( widget.loadNextPage == null ) return;

    // setState(() {
      isLoading = true;
    // });

    final movies = await widget.loadNextPage!();
    print('Se hizo');

    // setState(() {
      isLoading = false;
    // });

    if( movies.isEmpty ) {
      // setState(() {
        isLastPage = true;
      // });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 10
      ),
      child: MasonryGridView.count(
        controller: _scrollController,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        crossAxisCount: 3,
        itemCount: widget.movies.length,
        itemBuilder: (context, index) {

          if( index == 1 ) {
            return Column(
              children: [
                SizedBox(
                  height: 30,
                ),

                MoviePosterLink(
                  movie: widget.movies[index],
                )
              ],
            );
          }
          
          return MoviePosterLink(
            movie: widget.movies[index],
          );
        },
      ),
    );
  }
}

class MoviePosterLink extends StatelessWidget {

  final Movie movie;
  const MoviePosterLink({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/movie/${movie.id}'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(movie.posterPath),
      ),
    );
  }
}