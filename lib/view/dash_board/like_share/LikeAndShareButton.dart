// import 'package:flutter/material.dart';

// import '../../../common/constants/image_constants.dart';
// import '../../../common/constants/string_constants.dart';
// import '../../../common/extenstions/string_extenstions.dart';
// import '../../../core/api_mixin.dart';
// import 'body_content.dart';
// import 'body_main_content.dart';
// import 'bottom_like_share.dart';
// import 'feed_screen_header.dart';
// import 'lbody_bottom.dart';
// import 'news_image_vedio.dart';

// class LikeAndShareButton extends StatelessWidget with BaseContextHelpers {
//   const LikeAndShareButton({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           children: [
//             FeedScreenHeader(
//               circle_avatar_radus: 24,
//               circle_avatar_image: ImageConstants.userimage,
//               circle_avatar_image_usename: StringConstants.elonMusk.t(context),
//             ),
//             FeedThumbnail(
//               news_image: ImageConstants.thumbnailimage,
//             ),
//             addVertical(20),
//             FeedTitleContent(
//               news_Image_title_data: StringConstants.feedMainContent.t(context),
//             ),
//             addVertical(7),
//             feedSubContent(
//               SubContent: StringConstants.feedSubContent.t(context),
//             ),
//             addVertical(5),
//             BottomContent(
//               news_image_botom_data:
//                   StringConstants.feedBottomContent.t(context),
//             ),
//             BottomShareLike(
//               image_upload_time: StringConstants.time.t(context),
//               image_upload_likes: StringConstants.likes.t(context),
//               share_project_bundle_id: StringConstants.bundleid.t(context),
//               kebab_name: StringConstants.kebabmenu.t(context),
//               image_uplod_share: StringConstants.share.t(context),
//               share_image: ImageConstants.share.t(context),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
