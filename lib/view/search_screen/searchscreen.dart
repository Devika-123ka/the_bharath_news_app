import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../../view_model/dash_board_viewmodel.dart';
import '../widget/appbar_widget.dart';
import '../widget/text_field.dart';
import '../../common/constants/text_styles.dart';

class SearchScreen extends StatelessWidget with BaseContextHelpers {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _dashBoardViewModel = Provider.of<DashBoardViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(title: StringConstants.searchNEWS.t(context)),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            addVertical(20),
            InputTextField(
              isfilled: true,
              controller: _dashBoardViewModel.searchController,
              fillcolor: AppColors.white,
              keyboardType: TextInputType.name,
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
                _dashBoardViewModel.searchNewList(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
