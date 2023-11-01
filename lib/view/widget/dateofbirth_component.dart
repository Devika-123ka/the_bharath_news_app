import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/validations/validate_mixin.dart';
import '../../core/api_mixin.dart';
import 'text_field.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/constants/text_styles.dart';

class DateOfBirthComponent extends StatefulWidget with BaseContextHelpers,ValidationMixins{
  DateOfBirthComponent({super.key,
  required this.dateofbirthcontroller,
  this.fillcolor,
  this.enablebordercolor,
  this.hintstyle,
  this.contentpadding});
  TextEditingController dateofbirthcontroller;
  final Color? fillcolor;
  final Color? enablebordercolor;
  final TextStyle? hintstyle;
  final EdgeInsetsGeometry? contentpadding;

  @override
  State<DateOfBirthComponent>createState(){
    return _DateOfBirthComponent();
  }
}
class _DateOfBirthComponent extends State<DateOfBirthComponent>{
@override
Widget build(BuildContext context) {
   return  InputTextField(
                            controller:widget.dateofbirthcontroller,
                            isfilled: true,
                            readOnly: true,
                            validator:widget. validateDateOfBirth ,
                            fillcolor:widget.fillcolor??AppColors.app_bgcolor,
                            keyboardType: TextInputType.phone,
                            hintText: StringConstants.dateOfBirth.t(context),
                            hintstyle:widget.hintstyle?? TextStyles.body4(
                                color:
                                    AppColors.app_text_color.withOpacity(0.5)),
                            contentPadding:
                              widget.contentpadding??  EdgeInsets.symmetric(horizontal: 20),
                            suffixIcon: InkWell(
                                onTap: () {
                                  _selectDate(
                                      context,
                                      widget.dateofbirthcontroller);
                                },
                                child: Icon(Icons.calendar_today_outlined)),
                            enableBorderColor:widget.enablebordercolor?? AppColors.app_bgcolor,
                          );
  }
  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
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