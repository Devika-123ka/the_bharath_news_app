import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:flick_video_player/flick_video_player.dart';
import 'package:video_player/video_player.dart';
class FeedVideoPlayer extends StatelessWidget with BaseContextHelpers{
  const FeedVideoPlayer ({super.key});
  @override
  Widget build(BuildContext context) {
   
    final FlickManager flickManager = FlickManager(
        videoPlayerController:VideoPlayerController.networkUrl(Uri.parse('https://maheshvideos.s3.ap-south-1.amazonaws.com/fff56b825137e03479e2ffeb8575c3ba.mp4')));
   return Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.center,
    children:[ AspectRatio(
              aspectRatio: 16 / 9,
              child: FlickVideoPlayer(flickManager: flickManager),
            ),
            Positioned(
       bottom: -24,
          left: 320,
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