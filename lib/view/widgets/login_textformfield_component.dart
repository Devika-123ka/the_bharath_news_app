import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
class LoginTextfield extends StatelessWidget with BaseContextHelpers{
   LoginTextfield({super.key,required this.hintText});
  final String hintText;
  final textformfieldcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
  return   Container(
          height: getSize(context).height*0.06,
          width: getSize(context).width*0.9,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(30)
          ),
    child: TextFormField(
              controller: textformfieldcontroller,
                  style: TextStyles.body2(),
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: TextStyles.body2(color: AppColors.border_color),
                    suffixIcon: Icon(Icons.clear),
                    prefixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        addHorizontal(15),
                        addVertical(6),
                        Text(
                          "+91",
                          style: TextStyles.body2(),
                        ),
                       const VerticalDivider(thickness:2,color:AppColors.app_bgcolor,endIndent: 6,indent: 6,)
                      ],
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                     focusedBorder: OutlineInputBorder(
                                    borderSide:const BorderSide(color:AppColors.border_color),
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                  ),
                  
                ),
  );
  }
}