import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import 'package:the_bharat_news_app/view/widget/appbar_widget.dart';
import 'package:the_bharat_news_app/view/widget/text_field.dart';
import '../../common/constants/text_styles.dart';

class SearchScreen extends StatelessWidget with BaseContextHelpers{
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) {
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
                      ),
        ],
      ),
    ),
  );
  }

}