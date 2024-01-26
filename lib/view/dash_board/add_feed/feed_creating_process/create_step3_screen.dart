import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/validations/validate_mixin.dart';
import '../../../../common/constants/route_constant.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/button.dart';
import '../../../widget/text_field.dart';

class FeedStepThree extends StatelessWidget
    with BaseContextHelpers, ValidationMixins {
  FeedStepThree({super.key});
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final feedcontentviewmodel = Provider.of<CreateFeedViewModel>(context);
     YoutubePlayerController? _controller = YoutubePlayerController(initialVideoId:feedcontentviewmodel.youtubeurl.text);
    _controller.pause();
    final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.createFeedOrPoll.t(context),
        onTap: () {
          Navigator.pushNamed(context, RouteList.feedStepTwo);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                addVertical(15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    stepper(
                        AppColors.white,
                        AppColors.app_primary_color,
                        AppColors.app_primary_color,
                        '1',
                        AppColors.app_primary_color,
                       StringConstants.stepOne.t(context)),
                    stepper(
                        AppColors.white,
                        AppColors.app_primary_color,
                        AppColors.app_primary_color,
                        '2',
                        AppColors.app_primary_color,
                        StringConstants.stepTwo.t(context)),
                    stepper(
                        AppColors.white,
                        AppColors.app_primary_color,
                        AppColors.app_primary_color,
                        '3',
                        AppColors.app_primary_color,
                        StringConstants.stepThree.t(context)),
                  ],
                ),
                addVertical(15),
                LinearProgressIndicator(
                  minHeight: getSize(context).height * 0.003,
                  borderRadius: BorderRadius.circular(100),
                  backgroundColor: AppColors.profilecolor,
                  value: 1,
                  valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.app_primary_color),
                ),
                addVertical(20),
                title(
                  StringConstants.contentFeedOrPoll.t(context),
                ),
                addVertical(8),
                Stack(children: [
                  InputTextField(
                    controller: feedcontentviewmodel.createFeedTitle,
                    validator: (text) {
                      if (text!.split(' ').length > 20) {
                        return StringConstants.reachedMaxWords.t(context);
                      } else if (text.length == 0) {
                        return StringConstants.pleaseEnterTheFeedContent.t(context);
                      }
                      return null;
                    },
                    onChange: (value) {
                      feedcontentviewmodel.updateWordCount(value);
                      feedcontentviewmodel.countWords();
                    },
                    isfilled: true,
                    fillcolor: AppColors.white,
                    keyboardType: TextInputType.emailAddress,
                    hintText: StringConstants.enterYourFeedTilte.t(context),
                    maxLines: 10,
                    contentPadding: EdgeInsets.all(20),
                    hintstyle: TextStyles.body2(
                        color: AppColors.sub_title_color.withOpacity(0.4)),
                    enableBorderColor: AppColors.white,
                  ),
                  Positioned(
                      left: MediaQuery.of(context).size.width * 0.68,
                      bottom: MediaQuery.of(context).size.width * 0.04,
                      child: Consumer<CreateFeedViewModel>(
              builder: (context, wordCounter, _) {
                return Text(
                  '${wordCounter.wordCount} ${StringConstants.twentywords.t(context)}',
                  style: TextStyle(fontSize: 18),
                );
              },
            ),
           // Text(StringConstants.twentywords.t(context))
            )
                ]),
                addVertical(20),
                title(StringConstants.feedContentNewsOrPost.t(context)),
                addVertical(8),
                Stack(children: [
                  InputTextField(
                    controller: feedcontentviewmodel.createFeedSubTitle,
                    validator: (text) {
                      if (text!.split(' ').length > 60) {
                        return StringConstants.reachedMaxWords.t(context);
                      } else if (text.length == 0) {
                        return StringConstants.pleaseEnterTheFeedContent.t(context);
                      }
                      return null;
                    },
                    isfilled: true,
                    fillcolor: AppColors.white,
                    keyboardType: TextInputType.emailAddress,
                    hintText:
                        StringConstants.enterYourFeedContentHere.t(context),
                    maxLines: 15,
                    onChange: (value) {
                      feedcontentviewmodel.updatesubtitleWordCount(value);
                    },
                    contentPadding: EdgeInsets.all(20),
                    hintstyle: TextStyles.body2(
                        color: AppColors.sub_title_color.withOpacity(0.4)),
                    enableBorderColor: AppColors.white,
                  ),
                  addVertical(20),
                  Positioned(
                      left: MediaQuery.of(context).size.width * 0.68,
                      bottom: MediaQuery.of(context).size.width * 0.03,
                      child:  Consumer<CreateFeedViewModel>(
              builder: (context, subtitlewordCounter, _) {
                return Text(
                  '${subtitlewordCounter.subtitlewordCount} ${StringConstants.twentywords.t(context)}',
                  style: TextStyle(fontSize: 18),
                );
              },
            ),
                     // Text(StringConstants.sixtyWords.t(context))
                      )
                ]),
                addVertical(15),
              ],
            ),
          ),
        ),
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
                      text: StringConstants.back.t(context),
                      btnTxtColor: value == 0
                          ? AppColors.white
                          : AppColors.app_primary_color,
                      primary: value == 0
                          ? AppColors.app_primary_color
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                      onPressed: () {
                        selecteButtonNotifier.value = 0;
                        // Navigator.popUntil(context,ModalRoute.withName('/feedStepTwo'));
                        Navigator.pushNamed(context, RouteList.feedStepTwo);
                      },
                    ),
                    addHorizontal(5),
                    Button(
                      width: (getSize(context).width * 0.4),
                      buttonHeight: (getSize(context).height * 0.06),
                      fontSize: 16,
                      text: StringConstants.preview.t(context),
                      btnTxtColor: value == 1
                          ? AppColors.white
                          : AppColors.app_primary_color,
                      primary: value == 1
                          ? AppColors.app_primary_color
                          : AppColors.white,
                      borderRadius: BorderRadius.circular(30),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          selecteButtonNotifier.value = 1;
                          Navigator.pushNamed(context, RouteList.newFeed);
                        }
                      },
                    ),
                  ],
                );
              }),
        ),
      ),
    );
  }

  Widget title(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 10),
      child: Text(
        text,
        style: TextStyles.body4(),
      ),
    );
  }

  Widget stepper(
      Color insidebackgroundcolor,
      Color numbercolor,
      Color bordercolor,
      String stepnumber,
      Color textcolor,
      String stepnumbertext) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: bordercolor,
          child: CircleAvatar(
            radius: 12,
            backgroundColor: insidebackgroundcolor,
            child: Text(
              stepnumber,
              style: TextStyles.body4(
                  fontWeight: FontWeight.w500, color: numbercolor),
            ),
          ),
        ),
        addHorizontal(10),
        Text(
          stepnumbertext,
          style: TextStyles.caption2(
              fontWeight: FontWeight.w500, color: textcolor),
        )
      ],
    );
  }
}
