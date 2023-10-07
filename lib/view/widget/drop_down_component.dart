import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';

import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';


class CustomDropDown extends StatelessWidget with BaseContextHelpers {
  final List<DropdownMenuItem<Object>> items;
  final Function(Object?) onChanged;
  final String hintText;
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
      this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
      
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border_color)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          addHorizontal(10),
          Expanded(
            child: DropdownButtonHideUnderline(
                child: DropdownButton(
               
                 dropdownColor: AppColors.app_text_color,
              items: items,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.sub_title_color,
              ),
              value: value,
              hint: Text(
                hintText,
                style: TextStyles.subtitle(color: Color(0xff8A90A2)),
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
