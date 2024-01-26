import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/widget/bottom_navigation_bar_components.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../../models/response/all_news_resp.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../../view_model/report_view_model.dart';
import '../../../common/constants/constantdata.dart';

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
      body: Stack(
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
                              height: MediaQuery.of(context).size.height * 0.25,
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
                            itemCount: widget.newsData.pollOptions?.first.answersList?.length,
                            itemBuilder: (BuildContext context, int index) {
                              final obj = widget.newsData.pollOptions?.first.answersList?[index];
                              final selectedvalue = dashBoardViewModel
                                  .selectedpolllist
                                  .contains(obj?.answer);
                                  final selectedtextvalue = dashBoardViewModel
                                  .selectedpolllist
                                  .contains(newcontroller.text);
                              return InkWell(
                                splashColor: Colors.transparent,
                                child: ListTile(
                                  leading: selectedvalue||selectedtextvalue
                                      ? Icon(Icons.check_box)
                                      : Icon(Icons
                                          .check_box_outline_blank_outlined),
                                  onTap: () {
                                    setState(() {
                                    if(dashBoardViewModel.isvotedpoll==true){
                                   
                                    }else
                                      {if (selectedvalue||selectedtextvalue) {
                                      widget.newsData.pollOptions!.first.answersList!.first.type=="Enter Text"?dashBoardViewModel.selectedpolllist
                                            .remove(newcontroller.text.toString()):  dashBoardViewModel.selectedpolllist
                                            .remove(obj?.answer);
                                        
                                      } else {
                                  widget.newsData.pollOptions!.first.answersList!.first.type=="Enter Text"? dashBoardViewModel.selectedpolllist
                                            .add(newcontroller.text):      dashBoardViewModel.selectedpolllist
                                            .add(obj?.answer??"");
                                           
                                            print(dashBoardViewModel.selectedpolllist);
                                            print(dashBoardViewModel.selectedpolllist);
                                      }
                                       dashBoardViewModel.bottomnavigationbar();}
                                    });
                                  },
                                  title: widget.newsData.pollOptions!.first.answersList!.first.type=="Enter Text"?
                                   TextFormField(
                                          controller: newcontroller,
                                          style: TextStyles.body3(
                                              color: AppColors.app_text_color,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 16),
                                          autovalidateMode:
                                              AutovalidateMode.onUserInteraction,
                                        maxLines: 1,
                                          textAlign: TextAlign.start,
                                          decoration: InputDecoration(
                                            hintText: StringConstants.forOtherTypeHere
                                                .t(context),
                                            hintStyle: TextStyles.body4(
                                              color: AppColors.sub_title_color,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ):
                                   Text(obj?.answer??"")
                                 
                                ),
                              );
                            }),
                      ),
                      /*  ListTile(
                                        leading:dashBoardViewModel.selectedpolllist.contains(newcontroller.text)?  Icon(Icons.check_box):Icon(Icons.check_box_outline_blank_outlined),
                                        onTap: () {
                                          
                                          dashBoardViewModel.bottomnavigationbar();
                                          if(dashBoardViewModel.selectedpolllist.contains(newcontroller.text)){
                                            
                                            dashBoardViewModel.selectedpolllist.remove(newcontroller.text);
                                          }else{
                                           dashBoardViewModel.selectedpolllist.add(newcontroller.text);
                                          }
                                        },
                                        title: TextFormField(
                                          controller: newcontroller,
                                          style: TextStyles.body3(
                                              color: AppColors.app_text_color,
                                              fontWeight: FontWeight.w400,
                                              fontSize: 16),
                                          autovalidateMode:
                                              AutovalidateMode.onUserInteraction,
                                        maxLines: 1,
                                          textAlign: TextAlign.start,
                                          decoration: InputDecoration(
                                            hintText: StringConstants.forOtherTypeHere
                                                .t(context),
                                            hintStyle: TextStyles.body4(
                                              color: AppColors.sub_title_color,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                      )*/
                    ]),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: dashBoardViewModel.issubmitbuttonvisible == true
          ? BottomNavigationButton(
              text: StringConstants.submit.t(context),
              onPressed: () {
                dashBoardViewModel.ontappingsubmitbutton();
              },
            )
          : SizedBox(),
    );
  }
}
