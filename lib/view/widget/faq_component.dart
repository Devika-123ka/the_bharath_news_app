import 'package:flutter/material.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';

// ignore: must_be_immutable
class FaqComponent extends StatelessWidget with BaseContextHelpers {
  FaqComponent(
      {super.key,
      required this.question,
      required this.answer,
      required this.index});
  final String question;
  final String answer;
  final int index;
 // int _currentlyExpandedIndex = 0;
  ValueNotifier<bool> isexpanded = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isexpanded,
      builder: (context, value, child) {
        return Theme
        (
        data: ThemeData(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
          child: ExpansionTile(
            
            title: Text(
              question,
              style: TextStyles.body2(fontWeight: FontWeight.w500),
            ),
            maintainState: true,
            backgroundColor: AppColors.white,
            collapsedBackgroundColor: AppColors.white,
            tilePadding: EdgeInsets.only(right: 15, left: 20),
            trailing: CircleAvatar(
              radius: 12,
              backgroundColor: value == false
                  ? AppColors.sub_title_color.withOpacity(0.2)
                  : AppColors.app_primary_color,
              child: value == false
                  ? Icon(
                      Icons.keyboard_arrow_down_sharp,
                      color: AppColors.app_text_color,
                    )
                  : Icon(
                      Icons.keyboard_arrow_up_sharp,
                      color: AppColors.white,
                    ),
            ),
            
            onExpansionChanged: (value) {
              isexpanded.value = !isexpanded.value;
             /* if (isexpanded.value == true) {
                _currentlyExpandedIndex = index;
              } else {
                _currentlyExpandedIndex = 0;
        
              }*/
            },
            // initiallyExpanded: _currentlyExpandedIndex == index,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(20))),
            collapsedShape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(50))),
            expandedAlignment: FractionalOffset.topLeft,
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            childrenPadding: EdgeInsets.only(left: 18, right: 20, bottom: 12),
            children: [
              Text(
                answer,
                style: TextStyles.body4(color: AppColors.sub_title_color),
              ),
            ],
          ),
        );
      },
    );
  }
}
