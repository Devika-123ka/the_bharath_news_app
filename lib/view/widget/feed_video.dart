import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class FeedVideos extends StatefulWidget with BaseContextHelpers{
  FeedVideos({super.key});

  @override
  State<FeedVideos> createState() => _FeedVideosState();
}

class _FeedVideosState extends State<FeedVideos> {
  final videoURL= "https://youtu.be/d83S_SBh-kg?si=-oE2rsEu4TI7R7N1";
 late YoutubePlayerController _controller;
  @override
  void initState() {
    final videoId=YoutubePlayer.convertUrlToId(videoURL);
    _controller=YoutubePlayerController(initialVideoId: videoId!,flags: YoutubePlayerFlags(
      autoPlay: false,
      hideControls: false,
     startAt: 0, 
      ));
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
  return Stack(
     clipBehavior: Clip.none,
    children: [YoutubePlayer(
      controller: _controller,
      showVideoProgressIndicator: true,
      aspectRatio: 16/9,
       controlsTimeOut: Duration(minutes: 15),
      onReady: () => debugPrint("ready"),
      bottomActions: [
   
   CurrentPosition(),
   ProgressBar(
    colors: ProgressBarColors(
      playedColor:AppColors.app_primary_color,
      handleColor: AppColors.white),
      ),
     PlaybackSpeedButton()
      ],
    ),
    Positioned(
       bottom: -22,
          left: MediaQuery.of(context).size.width*0.8,
          child: Center(
            child: CircleAvatar(
              radius: 22,
              backgroundColor:AppColors.white,
              child: Center(
                  child: InkWell(
  
                onTap: () {
                  print("you like that image");
                },
                child: Icon(
                  Icons.favorite,
                  color: AppColors.app_primary_color,
                  
  
                ),
              )),
            ),
          ),
       )
    ]
  );
  }
}