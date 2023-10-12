import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../widget/appbar_widget.dart';
import '../../widget/drop_down_component.dart';

// ignore: must_be_immutable
class CreateFeedPoll extends StatelessWidget with BaseContextHelpers {
  CreateFeedPoll({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: StringConstants.createFeedPoll.t(context),
      ),
      body: Column(
        
        children: [
          Expanded(
            child: CustomDropDown(
              
                items: <String>[
                  'New Feed',
                  'Poll',
                ].map<DropdownMenuItem<String>>((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(
                      category,
                      style: TextStyle(fontSize: 14),
                    ),
                  );
                }).toList(),
                hintText: StringConstants.gender.t(context),
                hintstyle: TextStyles.body2(
                    color: AppColors.app_text_color, fontSize: 14)),
          ),
        ],
      ),
    );
  }
}
