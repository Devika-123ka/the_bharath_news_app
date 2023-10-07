import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/view/dash_board/like_share/like_share.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Colors.white,
      body:LikeShare(
          circle_avatar_radus: 24,
          circle_avatar_image: "assets/images/elon.jpeg",
          circle_avatar_image_usename: "Elon Musk",
          news_image: "assets/images/cbn2.jpeg",
          
          news_image_heading_data:
              "The countdown to the final battle of 2023 has begun with Prime Minister Narendra Modi sounding the poll bugle in Madhya Pradesh…",
          news_Image_body_data:
              "The countdown to the final battle of 2023 has begun with Prime Minister Narendra Modi sounding the poll bugle in Madhya Pradesh and Rajasthan. While Congress leader Rahul Gandhi has kick-started his party’s campaigning in Telangana, Rajasthan and in Chhattisgarh. For these assembly polls ahead of the Lok Sabha polls, the BJP is banking on the Modi factor while Congress is on its regional leaders",
          news_image_botom_data:
              "If you have any questions about this post you can flag",
          image_upload_time: "5 min",
          image_upload_likes: "10 Likes",
          share_project_bundle_id: "com.example.newsapp",
          share: "share",
        ), 
    );
  }
}