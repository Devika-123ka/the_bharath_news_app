import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/widget/add_news_youtube_player.dart';
import 'package:url_launcher/link.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../widget/youtube_video_component.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/button.dart';
import '../../../../view_model/create_feed_viewmodel.dart';

class PreviewScreen extends StatelessWidget with BaseContextHelpers {
  PreviewScreen({super.key});
  final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(1);
  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CreateFeedViewModel>(context);
    return SafeArea(
      child: Scaffold(
          backgroundColor: AppColors.app_bgcolor,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  width: double.infinity,
                  height: getSize(context).height * 0.30,
                  child: viewModel.contentTypeNotifier.value == "Image"
                      ? Image.network(
                          viewModel.feedPic ?? '',
                          height: getSize(context).height * 0.30,
                          width: getSize(context).width * 0.8,
                          fit: BoxFit.cover,
                        )
                      :/* Link(
                          target: LinkTarget.defaultTarget,
                          uri: Uri.parse(viewModel.youtubeurl.text),
                          builder: (BuildContext context,
                                  Future<void> Function()? followLink) =>
                              InkWell(
                                  splashColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  enableFeedback: false,
                                  onTap: followLink,
                                  child: youtubeFeedVideos(videoURL: viewModel.youtubeurl.text)),
                        
                        )*/
                   AddNewsyoutubeFeedVideos(
                      videoURL: viewModel.youtubeurl.text)
                  ),
              /*
                           Link(
                      target: LinkTarget.defaultTarget,
                      uri: Uri.parse(viewModel.youtubeurl.text),
                      builder: (BuildContext context,
                              Future<void> Function()? followLink) =>
                          InkWell(
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              enableFeedback: false,
                              onTap: followLink,
                              ),
                    )), */
              addVertical(30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  viewModel.createFeedTitle.text,
                  style: TextStyles.body2(
                      fontWeight: FontWeight.w500, color: AppColors.black),
                ),
              ),
              addVertical(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  viewModel.createFeedSubTitle.text,
                  style: TextStyles.body2(
                      fontSize: 16,
                      color: AppColors.black.withOpacity(0.8),
                      fontWeight: FontWeight.w400),
                ),
              ),
              addVertical(10),
            ],
          ),
          bottomNavigationBar: Container(
            width: double.infinity,
            decoration: BoxDecoration(
                color: AppColors.white, boxShadow: [BoxShadow(blurRadius: 6)]),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 26),
              child: ValueListenableBuilder(
                  valueListenable: selecteButtonNotifier,
                  builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Button(
                          width: (getSize(context).width * 0.4),
                          buttonHeight: (getSize(context).height * 0.06),
                          text: StringConstants.edit.t(context),
                          btnTxtColor: value == 0
                              ? AppColors.white
                              : AppColors.app_primary_color,
                          primary: value == 0
                              ? AppColors.app_primary_color
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(30),
                          onPressed: () {
                            Navigator.pushNamed(
                                context, RouteList.feedStepThree);
                            selecteButtonNotifier.value = 0;
                          },
                        ),
                        addHorizontal(5),
                        Button(
                          width: (getSize(context).width * 0.4),
                          buttonHeight: (getSize(context).height * 0.06),
                          fontSize: 16,
                          text: StringConstants.submit.t(context),
                          btnTxtColor: value == 1
                              ? AppColors.white
                              : AppColors.app_primary_color,
                          primary: value == 1
                              ? AppColors.app_primary_color
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(30),
                          onPressed: () {
                            selecteButtonNotifier.value = 1;
                            viewModel.addNews(context);
                          },
                        ),
                      ],
                    );
                  }),
            ),
          )),
    );
  }
}
