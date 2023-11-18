import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import "package:youtube_player_flutter/youtube_player_flutter.dart";

class youtubeFeedVideos extends StatefulWidget with BaseContextHelpers {
  youtubeFeedVideos({super.key, required this.videoURL});
  final String videoURL;
  @override
  State<youtubeFeedVideos> createState() => _FeedVideosState();
}

class _FeedVideosState extends State<youtubeFeedVideos> {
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
    // Pauses video while navigating to next page.
    _controller.dispose();
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _controller.dispose(); // Pause the video when navigating back
        return true;
      },
      child: Scaffold(
        backgroundColor: AppColors.black,
        body: YoutubePlayer(
          showVideoProgressIndicator: true,
          controller: _controller,

          aspectRatio: 16 / 9,

          // controlsTimeOut: Duration(seconds: 3),
          onReady: () => debugPrint("ready"),
          progressIndicatorColor: AppColors.app_primary_color,
          bottomActions: [
            // CurrentPosition(),
            /* ProgressBar(
        colors: ProgressBarColors(
          playedColor:AppColors.app_primary_color,
          handleColor: AppColors.white),
          ),*/
            PlaybackSpeedButton(),
            PlayPauseButton()
          ],
        ),
      ),
    );
  }
}
