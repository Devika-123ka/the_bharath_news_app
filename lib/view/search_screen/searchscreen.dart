import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import '../../common/constants/route_constant.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/image_constants.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../view_model/dash_board_viewmodel.dart';
import '../dash_board/notifications/notificationcardcomponents.dart';
import '../widget/appbar_widget.dart';
import '../widget/text_field.dart';
import '../../common/constants/text_styles.dart';

class SearchScreen extends StatelessWidget with BaseContextHelpers {
  SearchScreen({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return WillPopScope(
      onWillPop: () =>
          _dashBoardViewModel.searchScreenDefaultBackAction(context),
      child: Scaffold(
        backgroundColor: AppColors.app_bgcolor,
        appBar: AppBarWidget(
          title: StringConstants.searchNEWS.t(context),
          onTap: () {
            _dashBoardViewModel.navigatorSearchToUserProfile = false;
            _dashBoardViewModel.searchScreenDefaultBackAction(context);
          },
        ),
        body: Form(
          key: _formKey,
          child: Column(
            children: [
              addVertical(20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: InputTextField(
                  isfilled: true,
                  validator: (val) {
                    if (val!.isEmpty) {
                      return StringConstants.pleaseEnterData.t(context);
                    }
                    return null;
                  },
                  controller: _dashBoardViewModel.searchController,
                  fillcolor: AppColors.white,
                  textInputAction: TextInputAction.search,
                  hintText: StringConstants.search.t(context),
                  hintstyle: TextStyles.body2(
                      color: AppColors.app_text_color.withOpacity(0.6)),
                  prefixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      addHorizontal(15),
                      addVertical(4),
                      Icon(Icons.search),
                      VerticalDivider(
                        thickness: 3,
                        color: AppColors.app_text_color.withOpacity(0.5),
                        endIndent: 6,
                        indent: 6,
                      ),
                    ],
                  ),
                  enableBorderColor: AppColors.border_color.withOpacity(0.5),
                  onSubmitted: (val) {
                    if (_formKey.currentState!.validate()) {
                      _dashBoardViewModel.searchNewsList(context);
                    }
                  },
                ),
              ),
              addVertical(20),
              _dashBoardViewModel.isSearch
                  ? _dashBoardViewModel.searchData.isEmpty
                      ? Center(
                          child: Text(StringConstants.noSearchResult),
                        )
                      : Expanded(
                          child: ListView.builder(
                          itemCount: _dashBoardViewModel.searchData.length,
                          itemBuilder: (context, index) {
                            final obj = _dashBoardViewModel.searchData[index];
                            return obj.feedType == 'Ads'
                                ? SizedBox()
                                : InkWell(
                                    onTap: () {
                                      _dashBoardViewModel
                                          .navigatorSearchToUserProfile = true;
                                      _dashBoardViewModel.isSearch = true;
                                      _dashBoardViewModel.selectedIndex = index;
                                      Navigator.pushNamed(
                                          context, RouteList.searchListScreen);
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 7),
                                      child: NotificationCard(
                                          notificationTitle: obj.title ?? "",
                                          writerName:
                                              obj.user?.displayName ?? "",
                                          favoriteImage: ImageConstants.like,
                                          likes:
                                              '${obj.likeCount} ${StringConstants.likess.t(context)}',
                                          gallery: obj.thumbNail ?? "",
                                          placeHolder: '',
                                          bottomLiftRadius: Radius.circular(20),
                                          bottomRightRadius:
                                              Radius.circular(20),
                                          notification_update_time:
                                              '${Jiffy.parse(obj.createdAt ?? '').H} hrs ago'),
                                    ),
                                  );
                          },
                        ))
                  : SizedBox()
            ],
          ),
        ),
      ),
    );
  }
}
