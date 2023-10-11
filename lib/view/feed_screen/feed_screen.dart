import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/feed_images.dart';
import '../widget/feed_content.dart';
import '../widget/feed_writer_component.dart';
import '../widget/feed_video.dart';
import '../widget/feed_video_component.dart';

class FeedScreen extends StatelessWidget with BaseContextHelpers{
  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
      backgroundColor: AppColors.app_bgcolor,
       body: PageView(
        scrollDirection: Axis.vertical,
         children:[ Column(
          children: [
            FeedVideoPlayer(),
            addVertical(30),
            FeedContent(feedmaintitle:StringConstants.feedMainContent.t(context),
            feedsubcontent: StringConstants.feedSubContent.t(context), ),
            addVertical(60),
            FeedWriterName(feedwritername: 'Venkat Krishna Rao',),
           
          ],
         ),
         Column(
          children: [
            FeedVideos(),
            addVertical(30),
            FeedContent(feedmaintitle:StringConstants.feedMainContent.t(context),
            feedsubcontent: StringConstants.feedSubContent.t(context), ),
            addVertical(60),
            FeedWriterName(feedwritername: 'Venkat Krishna Rao',),
           
          ],
         ),
         Column(
          children: [
            FeedImage(news_image: ImageConstants.thumbnailimage),
            addVertical(30),
            FeedContent(feedmaintitle:StringConstants.feedMainContent.t(context),
            feedsubcontent: StringConstants.feedSubContent.t(context)) ,
            addVertical(25),
            FeedWriterName(feedwritername: 'Venkat Krishna Rao',),
           
          ],
         ),]
       ),
     ),
   );
  }
}