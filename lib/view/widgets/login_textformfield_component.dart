import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
class LoginTextfield extends StatelessWidget with BaseContextHelpers{
   LoginTextfield({super.key,required this.hintText});
  final String hintText;
  final textformfieldcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
  return   Container(
          height: getSize(context).height*0.06,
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
                    prefixIcon: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Row(
                        children: [
                          Text(
                            "+91",
                            style: TextStyles.body2(),
                          ),
                         const VerticalDivider(thickness:3,color:AppColors.border_color ,)
                        ],
                      ),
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