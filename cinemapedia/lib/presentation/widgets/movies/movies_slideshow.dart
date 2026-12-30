

import 'package:animate_do/animate_do.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MoviesSlideshow extends StatelessWidget {

  final List<Movie> movies;

  const new({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;
    
    return SizedBox(
      height: 210,
      width: double.infinity,
      child: Swiper(
        pagination: SwiperPagination(
          margin: EdgeInsets.only(
            top: 0
          ),
          builder: DotSwiperPaginationBuilder(
            activeColor: colors.primary,
            color: colors.secondary
          )
        ),
        itemCount: movies.length,
        // scale: 3.0,
        // viewportFraction: 0.8,
        itemBuilder: (context, index) {
          final movie = movies[index];

          return _Slide(movie: movie);
        },
      ),
    );

  }
}

class _Slide extends StatelessWidget {

  final Movie movie;

  const new({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {

    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black45,
          blurRadius: 10,
          offset: Offset(
            0,
            10
          )
        ),
      ]
    );

    return Padding(
      padding: EdgeInsets.only(
        bottom: 30
      ),
      child: DecoratedBox(
        decoration: decoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            movie.backdropPath,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if( loadingProgress != null ) {
                return DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black12
                  ),
                );
              }

              return FadeIn(
                child: child
              );
            },
          )
        ),
      ),
    );
  }
}