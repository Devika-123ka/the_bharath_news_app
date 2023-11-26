import 'package:dio/dio.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/image_constants.dart';
import '../../../core/api_mixin.dart';
import '../../../utils/alert_dialog.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../view_model/report_view_model.dart';
import 'package:http/http.dart' as http;

class FeedLikeShareComponent extends StatelessWidget with BaseContextHelpers {
  final int likeCount;
  final String shareUrl;
  final String time;
  final String imageurl;
  final String postId;
  final String title;
  final String contentType;
  const FeedLikeShareComponent(
      {super.key,
      required this.likeCount,
      required this.shareUrl,
      required this.time,
      required this.imageurl,
      required this.title,
      required this.postId,
      required this.contentType});

  @override
  Widget build(BuildContext context) {
    final reportviewModel = Provider.of<ReportViewModel>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 0.5,
              )
            ],
            borderRadius: BorderRadius.circular(25),
            color: AppColors.footerbgcolor),
        child: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              rowWidget(ImageConstants.clockpng, time, context),
              rowWidget(ImageConstants.favoriteicon,
                  '$likeCount ${StringConstants.likess.t(context)}', context),
              InkWell(
                  onTap: () async {
                    final dynamiclinkparms = DynamicLinkParameters(
                        link: Uri.parse("https://thebharat.com"),
                        uriPrefix: "https://thebharat.page.link/rniX",
                        androidParameters: AndroidParameters(
                            packageName: "com.thebharat.app",
                            fallbackUrl: Uri.parse(
                                "https://play.google.com/store/apps/details?id=com.thebharat.app")),
                        socialMetaTagParameters: SocialMetaTagParameters(
                          imageUrl: Uri.parse(
                              "https://my-news-app-bucket.s3.ap-south-1.amazonaws.com/d538d69159eda52f7e14c5695d6cf4d4.jpg"),
                          title: 'The Bharat',
                        ));
                    Uri link = await FirebaseDynamicLinks.instance
                        .buildLink(dynamiclinkparms);
                    // var link= await  FirebaseDynamicLinks.instance.buildShortLink(dynamiclinkparms);
                    // print(link);
                    // Share.share(link.toString());
                    // Share.shareXFiles([], subject: "", text: "");
                    final url = Uri.parse(
                        "https://my-news-app-bucket.s3.ap-south-1.amazonaws.com/d538d69159eda52f7e14c5695d6cf4d4.jpg");
                    final response = await http.get(url);
                    contentType == 'Image'
                        ? Share.shareXFiles([
                            XFile.fromData(
                              response.bodyBytes,
                              name: '',
                              mimeType: 'image/png',
                            ),
                          ],
                            text: '$title  https://thebharat.page.link/rniX')
                        : Share.share(
                            'https://www.youtube.com/watch?v=EroMPt0nY18',
                            subject: title);
                    //   Share.share(shareUrl);
                  },
                  child: rowWidget(ImageConstants.share,
                      StringConstants.share.t(context), context)),
              PopupMenuButton(
                  itemBuilder: (BuildContext context) => <PopupMenuEntry>[
                        PopupMenuItem(
                          onTap: () {
                            reportPopUp(context);
                          },
                          child: Text(
                            StringConstants.report.t(context),
                            style: TextStyles.body4(
                                color: AppColors.menutextcolor),
                          ),
                        ),
                        PopupMenuItem(
                          onTap: () {
                            dontrecomendedPopUp(
                                context,
                                StringConstants
                                    .weWontRecommendYouNEWSAndVideosFromThisChannelAgain
                                    .t(context), () {
                              reportviewModel.dontRecomendedNews(
                                  context, postId);
                            });
                          },
                          child: Text(
                            StringConstants.dontRecommend.t(context),
                            style: TextStyles.body4(
                                color: AppColors.menutextcolor),
                            textAlign: TextAlign.center,
                          ),
                        )
                      ])
            ],
          ),
        ),
      ),
    );
  }

  Widget rowWidget(icon, String name, BuildContext context) {
    return Row(
      children: [
        Image.asset(icon,
            height: getSize(context).height * 0.04,
            width: getSize(context).width * 0.04),
        addHorizontal(5),
        Text(name,
            style: TextStyles.body1(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}






// import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:share_plus/share_plus.dart';
// import '../../../common/constants/string_constants.dart';
// import '../../../common/extenstions/string_extenstions.dart';
// import '../../../common/constants/image_constants.dart';
// import '../../../core/api_mixin.dart';
// import '../../../utils/alert_dialog.dart';
// import '../../../common/constants/app_colors.dart';
// import '../../../common/constants/text_styles.dart';
// import '../../../view_model/report_view_model.dart';

// class FeedLikeShareComponent extends StatelessWidget with BaseContextHelpers {
//   final int likeCount;
//   final String shareUrl;
//   final String time;
//   final String postId;
//   final String imageurl;
//   final String title;
//   const FeedLikeShareComponent(
//       {super.key,
//       required this.likeCount,
//       required this.shareUrl,
//       required this.time,
//       required this.postId});
//      required this.imageurl,
//       required this.title});

//   @override
//   Widget build(BuildContext context) {
//     final reportviewModel = Provider.of<ReportViewModel>(context);
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//       child: Container(
//         decoration: BoxDecoration(
//             boxShadow: [
//               BoxShadow(
//                 blurRadius: 0.5,
//               )
//             ],
//             borderRadius: BorderRadius.circular(25),
//             color: AppColors.footerbgcolor),
//         child: Padding(
//           padding: const EdgeInsets.all(4.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               addHorizontal(5),
//               rowWidget(ImageConstants.clockpng, time, context),
//               rowWidget(ImageConstants.favoriteicon,
//                   '$likeCount ${StringConstants.likess.t(context)}', context),
//               InkWell(
//                   onTap: ()async {
//                  final dynamiclinkparms= DynamicLinkParameters(
//                       link:Uri.parse("https://thebharat.com") ,
//                       uriPrefix: "https://thebharat.page.link/rniX",
//                       androidParameters: AndroidParameters(packageName:"com.thebharat.app",
//                       fallbackUrl:Uri.parse("https://play.google.com/store/apps/details?id=com.thebharat.app")),
//                      socialMetaTagParameters: SocialMetaTagParameters(imageUrl:Uri.parse("https://my-news-app-bucket.s3.ap-south-1.amazonaws.com/d538d69159eda52f7e14c5695d6cf4d4.jpg"),title: 'The Bharat',)
//                       );
//                  Uri link=await FirebaseDynamicLinks.instance.buildLink(dynamiclinkparms);
//                  // var link= await  FirebaseDynamicLinks.instance.buildShortLink(dynamiclinkparms);
//                    // print(link);
//                     Share.share(link.toString());
//                  //   Share.share(shareUrl);
//                   },
//                   child: rowWidget(ImageConstants.share,
//                       StringConstants.share.t(context), context)),
//               PopupMenuButton(
//                   itemBuilder: (BuildContext context) => <PopupMenuEntry>[
//                         PopupMenuItem(
//                             onTap: () {
//                               reportPopUp(context);
//                             },
//                             child: Text(
//                               StringConstants.report.t(context),
//                               style: TextStyles.body4(
//                                   color: AppColors.menutextcolor),
//                             )),
//                         PopupMenuItem(
//                             onTap: () {
//                               dontrecomendedPopUp(
//                                   context,
//                                   StringConstants
//                                       .weWontRecommendYouNEWSAndVideosFromThisChannelAgain
//                                       .t(context), () {
//                                 reportviewModel.dontRecomendedNews(
//                                     context, postId);
//                               });
//                             },
//                             child: Text(
//                               StringConstants.dontRecommend.t(context),
//                               style: TextStyles.body4(
//                                   color: AppColors.menutextcolor),
//                               textAlign: TextAlign.center,
//                             )),
//                       ])
//             ],
//           ),
//         ),
//       ),);
    
//   }

//   Widget rowWidget(icon, String name, BuildContext context) {
//     return Row(
//       children: [
//         Image.asset(icon,
//             height: getSize(context).height * 0.04,
//             width: getSize(context).width * 0.04),
//         addHorizontal(5),
//         Text(name,
//             style: TextStyles.body1(fontSize: 12, fontWeight: FontWeight.w500)),
//       ],
//     );
//   }
// }
