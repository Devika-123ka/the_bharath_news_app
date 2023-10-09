import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';


class CustomDropDown extends StatefulWidget with BaseContextHelpers {
  final List<DropdownMenuItem<Object>> items;
 
  final String hintText;
  final TextStyle? style;
  final TextStyle? hintstyle;
 var initialvalue;
 
 
   CustomDropDown(
      {super.key,
      this.style,
    // required this.dropDownList,
      this.hintstyle,
      required this.items,
     
      required this.hintText,
     });

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.app_bgcolor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.app_bgcolor),),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: 10,),
          Expanded(
            child: DropdownButtonHideUnderline(
                child: DropdownButton(
                
                 dropdownColor: AppColors.app_primary_color,
              items: widget.items,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.sub_title_color,
              ),
              value: widget.initialvalue,
              hint: Text(
                widget.hintText,
                style: TextStyles.subtitle(color: Color(0xff8A90A2),fontSize: 16),
              ),
              onChanged:(newvalue){
                setState(() {
                  widget.initialvalue=newvalue;
                });
              },
            )),
          ),
        SizedBox(width: 10,)
        ],
      ),
    );
  }
}
