

import 'package:flutter/material.dart';
import 'package:toktik/domain/entities/video_post.dart';
import 'package:toktik/domain/repositories/video_posts_repository.dart';
import 'package:toktik/infrastructure/models/local_video_model.dart';
import 'package:toktik/shared/data/local_video_posts.dart';

class DiscoverProvider extends ChangeNotifier {

  bool initialLoading = true;
  List<VideoPost> videosList = [];

  final VideoPostsRepository videoPostsRepository;

  DiscoverProvider({required this.videoPostsRepository});

  Future<void> loadNextPage() async {

    await Future.delayed(
      Duration( seconds: 2 )
    );

    final newVideos = await videoPostsRepository.getTrendingVideosByPage(1);

    videosList.addAll( newVideos );
    initialLoading = false;
    notifyListeners();
  }

}