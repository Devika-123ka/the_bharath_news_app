import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/text_styles.dart';
import '../../core/api_mixin.dart';

class Button extends StatelessWidget with BaseContextHelpers {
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
  final Color? bordercolor;
  const Button(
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
      this.borderRadius,
      this.bordercolor});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? getSize(context).width,
      height: buttonHeight ?? 50,
      decoration: BoxDecoration(
        border: Border.all(color:bordercolor?? AppColors.app_primary_color),
        color: primary ?? AppColors.app_primary_color,
        borderRadius: borderRadius ?? BorderRadius.circular(30),
        
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: primary ?? AppColors.app_primary_color,
            shape: RoundedRectangleBorder(
                borderRadius: borderRadius ?? BorderRadius.circular(30),
                )),
        child: Text(
          text,
          style: style ??
              TextStyles.body1(
                  fontSize:fontSize ?? 18, color: btnTxtColor ?? AppColors.white),
        ),
      ),
    );
  }
}
