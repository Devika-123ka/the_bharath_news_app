import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_model/profile_view_model.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/validations/validate_mixin.dart';
import '../../core/api_mixin.dart';
import 'text_field.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';

// ignore: must_be_immutable
class DateOfBirthComponent extends StatefulWidget
    with BaseContextHelpers, ValidationMixins {
  DateOfBirthComponent(
      {super.key,
      required this.dateofbirthcontroller,
      this.fillcolor,
      this.enablebordercolor,
      this.hintstyle,
      this.contentpadding,
      this.onTap
     });
  TextEditingController dateofbirthcontroller;
  final Color? fillcolor;
  final Color? enablebordercolor;
  final TextStyle? hintstyle;
  final EdgeInsetsGeometry? contentpadding;
  dynamic Function()? onTap;
 

  @override
  State<DateOfBirthComponent> createState() {
    return _DateOfBirthComponent();
  }
}

class _DateOfBirthComponent extends State<DateOfBirthComponent> {
  @override
  Widget build(BuildContext context) {
    final profileviewmodel = Provider.of<ProfileViewModel>(context);
    return InputTextField(
      controller: widget.dateofbirthcontroller,
       canRequestFocus:profileviewmodel.readonly==true?false:true ,
      isfilled: true,
      readOnly: true,
      validator:  (value) {
    if (value!.isEmpty) {
      return StringConstants.pleaseenteryourDateofBirth.t(context);
    }
    return null;
  },
      fillcolor: widget.fillcolor ?? AppColors.app_bgcolor,
      keyboardType: TextInputType.datetime,
      hintText: StringConstants.dateOfBirth.t(context),
      hintstyle: widget.hintstyle ??
          TextStyles.body4(color: AppColors.app_text_color.withOpacity(0.5)),
      contentPadding:
          widget.contentpadding ?? EdgeInsets.symmetric(horizontal: 20),
          onTap:profileviewmodel.readonly==true?(){}:() {
            _selectDate(context, widget.dateofbirthcontroller);
          },
      suffixIcon: Icon(Icons.calendar_today_outlined),
      enableBorderColor: widget.enablebordercolor ?? AppColors.app_bgcolor,
    );
  }

  Future<void> _selectDate(
      BuildContext context, TextEditingController controller) async {
    DateTime currentDate = DateTime.now();
    DateTime maximumDate = DateTime(currentDate.year - 100);
    DateTime minimumDate = DateTime(currentDate.year - 13);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: minimumDate,
      firstDate: maximumDate,
      lastDate: minimumDate,
    );

    if (picked != null) {
      setState(() {
        final formattedDate = DateFormat("dd-MM-yyyy").format(picked);
        controller.text = formattedDate;
      });
    }
  }
}
