import 'package:flutter/material.dart';

import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';
import 'button.dart';

class BottomNavigationButton extends StatelessWidget with BaseContextHelpers {
  final String text;
  final Function()? onPressed;
  final Color? primary;
  final TextStyle? style;
  final num? buttonWidth;
  final BorderRadiusGeometry? borderRadius;
  final Color? btnTxtColor;
  final double? buttonHeight;
  final double? fontSize;
  final double? width;
  final FontWeight? fontWeight;
  const BottomNavigationButton(
      {super.key,
      required this.text,
      this.style,
      this.primary,
      this.buttonWidth,
      this.onPressed,
      this.btnTxtColor,
      this.fontSize,
      this.buttonHeight,
      this.width,
      this.fontWeight,
      this.borderRadius});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        
       color: AppColors.white,
        boxShadow: [BoxShadow(blurRadius: 1,color: Colors.grey,
        )]),
     
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 70, vertical: 10),
        child: Button(
          style: TextStyles.body1(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: btnTxtColor ?? AppColors.white),
          onPressed: onPressed,
          text: text,
        ),
      ),
    );
  }
}
