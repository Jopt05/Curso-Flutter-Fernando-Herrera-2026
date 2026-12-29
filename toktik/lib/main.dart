import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toktik/config/theme/app_theme.dart';
import 'package:toktik/infrastructure/datasources/local_video_datasource_impl.dart';
import 'package:toktik/infrastructure/repositories/video_posts_repository_impl.dart';
import 'package:toktik/presentation/providers/discover_provider.dart';
import 'package:toktik/presentation/screens/discover/discover_screen.dart';
 
void main() => runApp(MyApp());
 
class MyApp extends StatelessWidget {

  final videosPostRepository = VideoPostsRepositoryImpl(
    videoDatasource: LocalVideoDatasourceImpl()
  );

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => DiscoverProvider(
            videoPostsRepository: videosPostRepository
          )..loadNextPage(),
          lazy: false,
        )
      ],
      child: MaterialApp(
        theme: AppTheme().getTheme(),
        title: 'TokTik',
        home: DiscoverScreen()
      ),
    );
  }
}