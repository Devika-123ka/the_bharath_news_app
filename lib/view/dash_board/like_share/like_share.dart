//import 'dart:html';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/image_constants.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class LikeShare extends StatelessWidget with BaseContextHelpers {
  const LikeShare({
    super.key,
    //required this.Container_color,
    required this.circle_avatar_radus,
    required this.circle_avatar_image,
    required this.circle_avatar_image_usename,
    required this.news_image,
    required this.news_image_heading_data,
    required this.news_Image_body_data,
    required this.news_image_botom_data,
    required this.image_upload_time,
    required this.image_upload_likes,
    required this.share_project_bundle_id,
    required this.share,
  });
  //final Widget Container_color;
  final double circle_avatar_radus;
  final String circle_avatar_image;
  final String circle_avatar_image_usename;
  final String news_image;
  final String news_image_heading_data;
  final String news_Image_body_data;
  final String news_image_botom_data;
  final String image_upload_time;
  final String image_upload_likes;
  final String share_project_bundle_id;
  final String share;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            // height: getSize(context).height*0.07,
            // width: getSize(context).width,
            color: AppColors.black,
            child: Row(
              children: [
                addHorizontal(20),
                CircleAvatar(
                  radius: circle_avatar_radus,
                  backgroundImage: AssetImage(circle_avatar_image),
                ),
                addHorizontal(4),
                Text(
                  circle_avatar_image_usename,
                  style: TextStyles.body4(color: AppColors.error_message_color),
                ),
                // sizedboxs(0, 150),
                addHorizontal(130),
                const Icon(
                  Icons.search,
                  color: AppColors.white,
                ),
                // sizedboxs(0, 30),
                addHorizontal(30),
                const Icon(
                  Icons.menu,
                  color: Colors.white,
                )
              ],
            ),
          ),
          // Stack(
          //   children: [
          //     Container(
          //       width: getSize(context).width * 1.0,
          //       height: getSize(context).height * 0.35,
          //       color: AppColors.app_secondary_color,
                // child: Image.asset(
                //   news_image,
                //   fit: BoxFit.fill,
                // ),
          //     ),
          //     Positioned(
          //         right: -5,
          //         bottom: -10,
          //         child: SizedBox(
          //             height: 46,
          //             width: 46,
          //             child: InkWell(
          //               onTap: () {
          //                 //inkwel
          //                 print("like tap");
          //               },
          //               child: Center(child: Icon(Icons.favorite)),
          //             )))
          //   ],
          // ),
          Stack(
                        clipBehavior: Clip.none,
                          
                        children: [
                             Container(
                             
                              width: double.infinity,
                              height: getSize(context).height * 0.35,
                              child: Image.asset(
                  news_image,
                  fit: BoxFit.fill,
                ),
                              decoration: BoxDecoration(
                              color: AppColors.app_primary_color,
                             ),),
                             Positioned(
                              bottom: -22,
                              left: 300,
                               child: Center(
                                 child: CircleAvatar(
                                 radius: 18,
                                 backgroundColor: AppColors.app_bgcolor,
                              child: Center(child: Icon(Icons.favorite,color: AppColors.app_primary_color,)),
                                 ),
                               ),
                             ),
                          
                            
                       ],),
          addVertical(20),
          Center(
            child: Container(
              color: AppColors.white,
              height: getSize(context).height * 0.09,
              width: getSize(context).width * 0.92,
              child: Column(
                children: [
                  Text(
                    news_image_heading_data,
                    style: TextStyle(fontWeight: FontWeight.bold),//textstyles
                  )
                ],
              ),
            ),
          ),
          addVertical(7),
          Center(
            child: Container(
              width: getSize(context).width * 0.92,
              height: getSize(context).height * 0.28,
              color: AppColors.white,
              child: Column(
                children: [
                  Text(
                    news_Image_body_data,
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: Container(
              width: getSize(context).width * 0.82,
              height: getSize(context).height * 0.08,
              color: AppColors.white,
              child: Column(
                children: [
                  Text(
                    news_image_botom_data,
                    style: TextStyle(color: Colors.black38),
                  ),
                ],
              ),
            ),
          ),
          addVertical(5),
          Container(
            alignment: Alignment.center,
            width: MediaQuery.of(context).size.width,
            height: 56,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  icons_text(Icon(Icons.alarm_rounded), image_upload_time),
                  icons_text(
                      Icon(
                        Icons.favorite,
                      ),
                      image_upload_likes),
                  InkWell(
                      onTap: () {
                        Share.share(share_project_bundle_id);
                      },
                      child: icons_text(Icon(Icons.share), share)),
                Image.asset(ImageConstants.kebabmenu)
                ],
              ),
            ),
            decoration: BoxDecoration(
              border: Border.all(width: 2, color: AppColors.white),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: AppColors.black,
                ),
                BoxShadow(
                  color: AppColors.white,
                  offset: Offset(0.0, 0.0),
                  blurRadius: 2.0,
                  spreadRadius: 0.0,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget icons_text(Widget iconss, String Texts) {
    return Container(
      child: Row(
        children: [
          (iconss),
          Text(Texts),
        ],
      ),
    );
  }
}
