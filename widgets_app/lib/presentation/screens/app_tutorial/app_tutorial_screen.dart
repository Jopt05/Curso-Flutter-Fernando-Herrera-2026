import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo({required this.title, required this.caption, required this.imageUrl});
}

final slides = <SlideInfo>[
  SlideInfo(title: 'Busca comida', caption: 'Caption', imageUrl: 'assets/images/1.png'),
  SlideInfo(title: 'Entega rápida', caption: 'Caption 2', imageUrl: 'assets/images/2.png'),
  SlideInfo(title: 'Disfruta la comida', caption: 'Caption 3', imageUrl: 'assets/images/3.png'),
];

class AppTutorialScreen extends StatefulWidget {

  static const name = 'tutorial_screen';

  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {

  final _pageViewController = PageController();
  bool endReached = false;

  @override
  void initState() { 
    super.initState();
    
    _pageViewController.addListener(() {

      final page = _pageViewController.page ?? 0;
      if( !endReached && page >= (slides.length - 1.5) ) {
        endReached = true;
        setState(() {});
      };

    });
  }

  @override
  void dispose() { 
    _pageViewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            controller: _pageViewController,

            physics: BouncingScrollPhysics(),
            children: [
              ...slides.map(
                (slideData) => _Slide(slide: slideData)
              ),
            ],
          ),

          Positioned(
            right: 20,
            top: 50,
            child: TextButton(
              child: Text('Salir'),
              onPressed: () {
                context.pop();
              },
            ),
          ),

          endReached ? Positioned(
            bottom: 50,
            right: 30,
            child: FilledButton(
              child: Text('Comenzar'),
              onPressed: () {
                context.pop();
              },
            ),
          ) : SizedBox()
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {

  final SlideInfo slide;

  const _Slide({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {

    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.titleMedium;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 30
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image(
              image: AssetImage(
                slide.imageUrl
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text(slide.title, style: titleStyle),
            SizedBox(
              height: 20,
            ),
            Text( slide.caption, style: captionStyle ),
          ],
        ),
      ),
    );
  }
}