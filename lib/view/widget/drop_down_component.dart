import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import '../../view_model/create_feed_viewmodel.dart';

// ignore: must_be_immutable
class CustomDropDown extends StatefulWidget with BaseContextHelpers {
  final List<DropdownMenuItem<Object>> items;

  final String hintText;
  final TextStyle? style;
  final TextStyle? hintstyle;
  final BoxDecoration? decoration;
  var initialvalue;
  CustomDropDown({
    super.key,
    this.style,
    // required this.dropDownList,
    this.hintstyle,
    required this.items,
    this.decoration,
    required this.hintText,
  });

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  @override
  Widget build(BuildContext context) {
    final districtsviewmodel=Provider.of<CreateFeedViewModel>(context);
    return Container(
      decoration: widget.decoration?? BoxDecoration(
       color: AppColors.white,
         
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.white)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: DropdownButtonHideUnderline(
                child: DropdownButton(
              dropdownColor: AppColors.white,
              items: widget.items,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.sub_title_color,
              ),
              value: widget.initialvalue,
              hint: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text(
                  widget.hintText,
                  style: widget.hintstyle ??
                      TextStyles.subtitle(
                          color: Color(0xff8A90A2), fontSize: 16),
                ),
              ),
              onChanged: (newvalue) {
                setState(() {
                  widget.initialvalue = newvalue;
                districtsviewmodel.selectedState=newvalue.toString() as String?;
                districtsviewmodel.filterDistricts();
                });
              },
            )),
          ),
          SizedBox(
            width: 5,
          )
        ],
      ),
    );
  }
}
