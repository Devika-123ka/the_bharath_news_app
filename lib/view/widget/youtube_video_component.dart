import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import "package:youtube_player_flutter/youtube_player_flutter.dart";

class youtubeFeedVideos extends StatefulWidget with BaseContextHelpers{
  youtubeFeedVideos({super.key,required this.videoURL});
 final String videoURL;
  @override
  State<youtubeFeedVideos> createState() => _FeedVideosState();
}

class _FeedVideosState extends State<youtubeFeedVideos> {
 
 late YoutubePlayerController _controller;
  @override
  void initState() {
    final videoId=YoutubePlayer.convertUrlToId(widget.videoURL);
    _controller=YoutubePlayerController(initialVideoId: videoId!,flags:YoutubePlayerFlags(
      autoPlay: false,
      mute: false
      ),);
    super.initState();
  }


   @override
  void deactivate() {
    // Pauses video while navigating to next page.
    _controller.pause();
    super.deactivate();
  }
  
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: AppColors.black,
    body: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        aspectRatio: 16/9,
         controlsTimeOut: Duration(seconds: 3),
        onReady: () => debugPrint("ready"),
        bottomActions: [
     
     CurrentPosition(),
     ProgressBar(
      colors: ProgressBarColors(
        playedColor:AppColors.app_primary_color,
        handleColor: AppColors.white),
        ),
       PlaybackSpeedButton(),
       PlayPauseButton()
        ],
      ),
  );
   
  }
}