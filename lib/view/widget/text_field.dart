import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:the_bharat_news_app/common/constants/app_colors.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

class InputTextField extends StatelessWidget with BaseContextHelpers {
  final TextEditingController? controller;
  final String? hintText;
  final double? width;
  final TextStyle? hintstyle;
  final Widget? prefixIcon;
  final bool obsecureText;
  final InputDecoration? decoration;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Function(String value)? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final TextAlign? textAlign;
  final Color? fillcolor;
  final bool? isfilled;
  final int? maxLines;
  final int? maxLength;
  final String? label;
  final OutlineInputBorder? border;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final double? borderRadius;
  final TextStyle? labelstyle;
  final InputBorder? enableborder;
  final Color? titleColor;
  const InputTextField(
      {Key? key,
      this.label,
      this.controller,
      this.textAlign,
      this.maxLines,
      this.isfilled = false,
      this.width,
      this.decoration,
      this.contentPadding,
      this.onTap,
      this.border,
      this.enableborder,
      this.labelstyle,
      this.fillcolor,
      this.inputFormatters,
      this.keyboardType,
      this.hintText,
      this.obsecureText = false,
      this.suffixIcon,
      this.hintstyle,
      this.prefixIcon,
      this.validator,
      this.borderRadius,
      this.maxLength,
      this.titleColor})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        addVertical(10),
        Container(
          height: getSize(context).height*0.06,
          child: TextFormField(
            style: TextStyle(
              color: AppColors.app_text_color,
              backgroundColor: AppColors.white,
              fontWeight: FontWeight.w400,
            ),
            controller: controller,
            maxLines: maxLines ?? 1,
            obscureText: obsecureText,
            validator: validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            maxLength: maxLength,
            keyboardType: keyboardType,
            textAlign: textAlign ?? TextAlign.start,
            decoration: InputDecoration(
              errorStyle: TextStyle(
                color: AppColors.error_message_color,
              ),
              labelStyle: labelstyle,
              fillColor: fillcolor,
              filled: isfilled ?? false,
              enabledBorder: enableborder ??
                  OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide(color: AppColors.app_text_color),
                  ),
              labelText: label,
              contentPadding: contentPadding ?? EdgeInsets.fromLTRB(10, 10, 0, 0),
              suffixIcon: suffixIcon,
              hintText: hintText,
              hintStyle: hintstyle ??
                  TextStyle(
                    color: AppColors.app_text_color,
                    fontWeight: FontWeight.w400,
                  ),
              prefixIcon: prefixIcon,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(
                  color: AppColors.app_text_color,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
