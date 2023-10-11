import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/image_constants.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/widget/feed_images.dart';
import 'package:the_bharat_news_app/view/widget/feed_main_content.dart';
import 'package:the_bharat_news_app/view/widget/feed_sub_content.dart';
import 'package:the_bharat_news_app/view/widget/feed_writer_component.dart';
import 'package:the_bharat_news_app/view/widget/feed_video.dart';
import 'package:the_bharat_news_app/view/widget/feed_video_component.dart';

class FeedScreen extends StatelessWidget with BaseContextHelpers{
  @override
  Widget build(BuildContext context) {
   return SafeArea(
     child: Scaffold(
      backgroundColor: AppColors.app_bgcolor,
       body: Column(
        children: [
          FeedVideos(),
          addVertical(30),
          FeedMainContent(feedmaintitle:StringConstants.feedMainContent.t(context) ),
          addVertical(16),
          FeedSubContent(feedsubcontent: StringConstants.feedSubContent.t(context)),
          addVertical(60),
          FeedWriterName(feedwritername: 'Venkat Krishna Rao',),
         
        ],
       ),
     ),
   );
  }
}