import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../utils/sucess_alert_dialog.dart';
import '../../widget/bottom_navigation_bar_components.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../../models/response/all_news_resp.dart';
import '../../../view_model/dash_board_viewmodel.dart';

// ignore: must_be_immutable
class PollMultiSelection extends StatefulWidget with BaseContextHelpers {
  PollMultiSelection({super.key, required this.newsData});
  final NewsResponse newsData;

  @override
  State<PollMultiSelection> createState() => _PollMultiSelectionState();
}

class _PollMultiSelectionState extends State<PollMultiSelection> {
  final newcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.32,
                      child: CachedNetworkImage(
                        fit: BoxFit.fitHeight,
                        imageUrl: widget.newsData.thumbNail ?? '',
                        placeholder: (context, url) => Center(
                            child: const CupertinoActivityIndicator(
                                color: AppColors.app_primary_color)),
                        errorWidget: (context, url, error) => Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 60, vertical: 30),
                                child: new Image.asset(
                                  ImageConstants.logo,
                                  fit: BoxFit.fitWidth,
                                ),
                              ),
                              Text(
                                StringConstants.noImage.t(context),
                                style: TextStyles.body2(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.white),
                              )
                            ],
                          ),
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                Stack(
                    alignment: AlignmentDirectional.centerStart,
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.06,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Align(
                              alignment: Alignment.centerLeft,
                              child: Image.asset(
                                ImageConstants.logo,
                                height:
                                    MediaQuery.of(context).size.height * 0.25,
                                width: MediaQuery.of(context).size.width * 0.25,
                              )),
                        ),
                        color: AppColors.app_primary_color,
                      ),
                    ]),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    widget.newsData.title ?? '',
                    maxLines: 3,
                    style: TextStyles.body2(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black),
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.3,
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Expanded(
                          child: ListView.builder(
                              shrinkWrap: true,
                              itemExtent: 55,
                              padding: EdgeInsets.zero,
                              itemCount: widget.newsData.pollOptions?.first
                                  .answersList?.length,
                              itemBuilder: (BuildContext context, int index) {
                                final obj = widget.newsData.pollOptions?.first
                                    .answersList?[index];
                                final selectedvalue = dashBoardViewModel
                                    .selectedPollList
                                    .contains(obj?.answer);
                                final selectedtextvalue = dashBoardViewModel
                                    .selectedPollList
                                    .contains(newcontroller.text);
                                    final optionselected=dashBoardViewModel.selectedPollList.contains(dashBoardViewModel.commonAnswers);
                                return InkWell(
                                  splashColor: Colors.transparent,
                                  child: ListTile(
                                      leading: selectedvalue ||
                                              selectedtextvalue||optionselected
                                          ? Icon(Icons.check_box)
                                          : Icon(Icons
                                              .check_box_outline_blank_outlined),
                                      onTap: () {
                                        widget.newsData.isPollOption == 1
                                            ?print("List Length: ${widget.newsData.selectedPollOptions?.first.answersList?.length}")
                                            : setState(() {
                                                if (dashBoardViewModel
                                                        .isvotedpoll ==
                                                    true) {
                                                      print(dashBoardViewModel.selectedPollList);
                                                } else {
                                                  if (selectedvalue ||
                                                      selectedtextvalue) {
                                                    widget
                                                                .newsData
                                                                .pollOptions!
                                                                .first
                                                                .answersList?[
                                                                    index]
                                                                .type ==
                                                            "Enter Text"
                                                        ? dashBoardViewModel
                                                            .selectedPollList
                                                            .remove(
                                                                newcontroller
                                                                    .text
                                                                    .toString())
                                                        : dashBoardViewModel
                                                            .selectedPollList
                                                            .remove(
                                                                obj?.answer);
                                                  } else {
                                                    widget
                                                                .newsData
                                                                .pollOptions!
                                                                .first
                                                                .answersList?[
                                                                    index]
                                                                .type ==
                                                            "Enter Text"
                                                        ? newcontroller
                                                                .text.isEmpty
                                                            ? showSnackBarMessage(
                                                                context,
                                                                'Enter data on textformfield')
                                                            : dashBoardViewModel
                                                                .selectedPollList
                                                                .add(
                                                                    newcontroller
                                                                        .text)
                                                        : dashBoardViewModel
                                                            .selectedPollList
                                                            .add(obj?.answer ??
                                                                "");
                                                    print(dashBoardViewModel
                                                        .selectedPollList);
                                                  }
                                                  dashBoardViewModel
                                                      .bottomnavigationbar();
                                                }
                                              });
                                      },
                                      title:widget.newsData.isPollOption==1 ? Text(widget.newsData.selectedPollOptions?.first.answersList?[index]??''):
                                       widget.newsData.pollOptions!.first
                                                  .answersList?[index].type ==
                                              "Enter Text"
                                          ? TextFormField(
                                              controller: newcontroller,
                                               keyboardType: widget.newsData.isPollOption==1?TextInputType.none:TextInputType.emailAddress,
                                               canRequestFocus: widget.newsData.isPollOption==1?false:true,
                                              style: TextStyles.body3(
                                                  color:
                                                      AppColors.app_text_color,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 16),
                                              
                                              maxLines: 1,
                                              textAlign: TextAlign.start,
                                              decoration: InputDecoration(
                                                hintText: StringConstants
                                                    .forOtherTypeHere
                                                    .t(context),
                                                hintStyle: TextStyles.body4(
                                                  color:
                                                      AppColors.sub_title_color,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            )
                                          : Text(obj?.answer ?? "")),
                                );
                              }),
                        ),
                      ]),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: dashBoardViewModel.isSubmitButtonVisible == true
          ? widget.newsData.isPollOption == null
              ? BottomNavigationButton(
                  text: StringConstants.submit.t(context),
                  onPressed: () {
                    dashBoardViewModel.ontappingsubmitbutton(
                        widget.newsData.pollOptions?.first.question,
                        widget.newsData.id,
                        context);
                  },
                )
              : SizedBox()
          : SizedBox(),
    );
  }
}
