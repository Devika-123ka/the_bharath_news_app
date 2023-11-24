import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../common/constants/app_colors.dart';
import '../../core/api_mixin.dart';
import '../../common/constants/text_styles.dart';

class InputTextField extends StatelessWidget with BaseContextHelpers {
  final TextEditingController? controller;
  final String? hintText;
  final double? width;
  final TextStyle? hintstyle;
  final Widget? prefixIcon;
  final bool obsecureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Function(String value)? onChange;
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
  final Color? enableBorderColor;
  final Color? borderColor;
  final FocusNode? focusNode;
  final bool? readOnly;
  final bool? canRequestFocus;
  final String? initialValue;
  final Function()? onTap;
  final Function(String?)? onSubmitted;
  final TextInputAction? textInputAction;
  const InputTextField(
      {Key? key,
      this.label,
      this.focusNode,
      this.controller,
      this.textAlign,
      this.maxLines,
      this.isfilled = false,
      this.width,
      this.contentPadding,
      this.onChange,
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
      this.titleColor,
      this.enableBorderColor,
      this.borderColor,
      this.readOnly,
      this.initialValue,
      this.canRequestFocus,
      this.onTap,
      this.onSubmitted,
      this.textInputAction});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      canRequestFocus: canRequestFocus ?? true,
      initialValue: initialValue,
      onChanged: onChange,
      textInputAction: textInputAction,
      onTap: onTap,
      onFieldSubmitted: onSubmitted,
      style: TextStyles.body3(
          color: AppColors.app_text_color,
          fontWeight: FontWeight.w400,
          fontSize: 16),
      controller: controller,
      readOnly: readOnly ?? false,
      inputFormatters: inputFormatters,
      maxLines: maxLines ?? 1,
      obscureText: obsecureText,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLength: maxLength,
      keyboardType: keyboardType,
      textAlign: textAlign ?? TextAlign.start,
      decoration: InputDecoration(
        errorStyle: TextStyles.body3(
            fontWeight: FontWeight.w400,
            color: AppColors.error_message_color,
            height: 0.3),
        labelStyle: labelstyle,
        fillColor: fillcolor,
        filled: isfilled ?? false,
        enabledBorder: enableborder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide(
                  color: enableBorderColor ?? AppColors.app_text_color),
            ),
        labelText: label,
        contentPadding: contentPadding ?? EdgeInsets.fromLTRB(10, 10, 12, 0),
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: hintstyle ??
            TextStyles.body4(
              color: AppColors.sub_title_color,
              fontWeight: FontWeight.w400,
            ),
        prefixIcon: prefixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide(
            color: borderColor ?? AppColors.border_color,
          ),
        ),
      ),
    );
  }
}
