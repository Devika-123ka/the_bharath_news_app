import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import "package:youtube_player_flutter/youtube_player_flutter.dart";

class AddNewsyoutubeFeedVideos extends StatefulWidget with BaseContextHelpers {
  AddNewsyoutubeFeedVideos({super.key, required this.videoURL});
  final String videoURL;
  @override
  State<AddNewsyoutubeFeedVideos> createState() => _FeedVideosState();
}

class _FeedVideosState extends State<AddNewsyoutubeFeedVideos> {
  late YoutubePlayerController _controller;
  @override
  void initState() {
    final videoId = YoutubePlayer.convertUrlToId(widget.videoURL);
    _controller = YoutubePlayerController(
      initialVideoId: videoId ?? '',
      flags: YoutubePlayerFlags(autoPlay: false, mute: false),
    );
    super.initState();
  }

  @override
  void deactivate() {
    _controller.dispose();
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _controller.dispose(); 
        return true;
      },
      child: Scaffold(
        backgroundColor: AppColors.black,
        body: Stack(
          children: [YoutubePlayer(
            showVideoProgressIndicator: true,
            controller: _controller,
            aspectRatio: 16 / 9,
            onReady: () => debugPrint("ready"),
            progressIndicatorColor: AppColors.app_primary_color,
            bottomActions: [
              PlaybackSpeedButton(),
              PlayPauseButton()
            ],
          ),
           /*Center(
              child: FloatingActionButton(
                onPressed: () {
                  _controller.pause();
                },
                child: Icon(Icons.pause),
              ),
            ),*/
          ]
        ),
        
    ),
      );
  }
}
