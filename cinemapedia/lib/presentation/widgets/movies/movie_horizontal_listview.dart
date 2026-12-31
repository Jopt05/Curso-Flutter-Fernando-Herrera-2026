import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MovieHorizontalListview extends StatefulWidget {

  final List<Movie> movies;
  final String? title;
  final String? subtitle;
  final VoidCallback? loadNextPage;

  const new({
    super.key, 
    required this.movies, 
    this.title, 
    this.subtitle,
    this.loadNextPage
  });

  @override
  State<MovieHorizontalListview> createState() => _MovieHorizontalListviewState();
}

class _MovieHorizontalListviewState extends State<MovieHorizontalListview> {

  final scrollController = ScrollController();

  @override
  void initState() { 
    super.initState();
    
    scrollController.addListener(() {

      if( widget.loadNextPage == null ) return;

      if( scrollController.position.pixels + 200 >=
        scrollController.position.maxScrollExtent ) {
          widget.loadNextPage!();
      }

    });
  }

  @override
  void dispose() { 
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350,
      child: Column(
        children: [

          if( widget.title != null || widget.subtitle != null )
            _Title(
              title: widget.title,
              subTitle: widget.subtitle,
            ),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: widget.movies.length,
              scrollDirection: Axis.horizontal,
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                
                return _Slide(movie: widget.movies[index]);

              },
            ),
          )

        ],
      ),
    );
  }
}

class _Title extends StatelessWidget {

  final String? title;
  final String? subTitle;

  const new({super.key, this.title, this.subTitle});

  @override
  Widget build(BuildContext context) {

    final titleStyle = Theme.of(context).textTheme.titleLarge;

    return Container(
      padding: EdgeInsets.only(
        top: 10
      ),
      margin: EdgeInsets.symmetric(
        horizontal: 10
      ),
      child: Row(
        children: [

          if( title != null )
            Text(
              title!,
              style: titleStyle,
            ),

          Spacer(),

          if( subTitle != null )
            FilledButton.tonal(
              onPressed: () {
                
              },
              child: Text(
                subTitle!
              ),
            )

        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {

  final Movie movie;

  const new({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {

    final textStyles = Theme.of(context).textTheme;
    
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 8
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          // Imagen 
          SizedBox(
            width: 120,
            height: 200,
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20),
              child: Image.network(
                movie.posterPath,
                width: 150,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {

                  if( loadingProgress != null ) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  return GestureDetector(
                    onTap: () {
                      context.push(
                        '/movie/${ movie.id }'
                      );
                    },
                    child: BounceIn(
                      child: child,
                    ),
                  );
                },
              ),
            ),
          ),

          SizedBox(
            height: 5,
          ),

          // Titulo 
          SizedBox(
            width: 150,
            child: Text(
              movie.title,
              maxLines: 2,
              style: textStyles.titleSmall,
            ),
          ),

          // Rating 
          Row(
            children: [
              Icon(
                Icons.star_half_outlined,
                color: Colors.yellow.shade800,
              ),
              SizedBox(
                width: 3,
              ),
              Text(
                '${ HumanFormats.number(movie.voteAverage) }',
                style: textStyles.bodyMedium?.copyWith(
                  color: Colors.yellow.shade800
                ),
              ),
              SizedBox(
                width: 30,
              ),
              Text(
                '${ HumanFormats.number(movie.popularity) }',
                style: textStyles.bodySmall,
              )
            ],
          )

        ],
      ),
    );

  }
}