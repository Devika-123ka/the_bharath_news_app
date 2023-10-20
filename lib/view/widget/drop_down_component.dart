import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import '../../view_model/create_feed_viewmodel.dart';

class CustomDropDown extends StatelessWidget with BaseContextHelpers {
  final List<DropdownMenuItem<Object>> items;
  final Function(Object?) onChanged;
  final String hintText;
  final Color?bgcolor;
  final BoxDecoration? decoration;
  final TextStyle? style;
  final TextStyle? hintstyle;
  final Object? value;
  const CustomDropDown(
      {super.key,
      this.style,
      //required this.dropDownList,
      this.hintstyle,
      required this.items,
      required this.onChanged,
      required this.hintText,
      this.value,
      this.decoration, this.bgcolor});

  @override
  Widget build(BuildContext context) {
    final districtsviewmodel=Provider.of<CreateFeedViewModel>(context);
    return Container(
      decoration: decoration ??
          BoxDecoration(
              color:bgcolor??AppColors.white,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: AppColors.white)),
         child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          addHorizontal(10),
          Expanded(
            child: DropdownButtonHideUnderline(
                child: DropdownButton(
                  padding: EdgeInsets.only(left: 8,right: 8),
                 
              items: items,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.sub_title_color,
              ),
              value: value,
              hint: Text(
                hintText,
                style: TextStyles.body4(color: AppColors.app_text_color.withOpacity(0.5)),
              ),
              onChanged: onChanged,
            )),
          ),
          addHorizontal(5)
        ],
      ),
    );
  }
}
