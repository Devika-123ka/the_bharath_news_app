import 'package:flick_video_player/flick_video_player.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';

import '../../../../view_model/create_feed_viewmodel.dart';

class FeedVideoComponent extends StatelessWidget {
  const FeedVideoComponent({super.key});

  @override
  Widget build(BuildContext context) {
     final feedvideoViewModel = Provider.of<CreateFeedViewModel>(context);
    // final args = ModalRoute.of(context)!.settings.arguments as Map;
      final FlickManager flickManager = FlickManager(
        videoPlayerController:
            VideoPlayerController.networkUrl(Uri.parse(feedvideoViewModel.youtubeurl.text)));
    return FlickVideoPlayer(
      flickManager: flickManager,
    );
  }
}