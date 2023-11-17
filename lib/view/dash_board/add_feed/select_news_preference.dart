import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/route_constant.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/create_feed_viewmodel.dart';
import '../../widget/appbar_widget.dart';
import '../../widget/button.dart';
import '../../widget/text_field.dart';

class SelectNewsPreference extends StatelessWidget with BaseContextHelpers {
  const SelectNewsPreference({super.key});

  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.selectNewsPreference.t(context),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            addVertical(10),
            titleHeading(
              StringConstants.selectRegional.t(context),
            ),
            addVertical(8),
            dropdown(
              controller:TextEditingController(
                text:  addingpreferenceviewmodel.preferedStateValueNotifier.value!.isNotEmpty?
                addingpreferenceviewmodel.preferedStateValueNotifier.value!.join(', '):'',
              ), 
               // initialValue:
                    //addingpreferenceviewmodel.preferedStateValueNotifier.value,
                context,
                hinttext: StringConstants.selectState.t(context), onTap: () {
              Navigator.pushNamed(context, RouteList.selectStatePreference);
            }),
            addVertical(10),
            titleHeading(
              StringConstants.selectDistricts.t(context),
            ),
            addVertical(8),
            dropdown(
              controller: TextEditingController(
                text:  addingpreferenceviewmodel.preferedDistValueNotifier.value!.isNotEmpty?
                addingpreferenceviewmodel.preferedDistValueNotifier.value!.join(', '):"",
              ),
               // initialValue:
                 //   addingpreferenceviewmodel.preferedDistValueNotifier.value,
                context,
                hinttext: StringConstants.selectDistricts.t(context),
                onTap: () {
              Navigator.pushNamed(context, RouteList.selectDistricts);
            }),
            addVertical(10),
            titleHeading(
              StringConstants.selectCategory.t(context),
            ),
            addVertical(8),
            dropdown(
              controller: TextEditingController(
                text:  addingpreferenceviewmodel.preferedCategoryValueNotifier.value!.isNotEmpty?
                addingpreferenceviewmodel.preferedCategoryValueNotifier.value!.join(', '):"",
              ),
              //  initialValue: addingpreferenceviewmodel
                //    .preferedCategoryValueNotifier.value,
                context,
                hinttext: StringConstants.selectCategory.t(context), onTap: () {
              Navigator.pushNamed(context, RouteList.selectCategory);
            }),
            Spacer(),
            Center(
              child: Button(
                width: getSize(context).width * 0.6,
                buttonHeight: getSize(context).height * 0.06,
                text: StringConstants.getStarted.t(context),
                onPressed: () {},
              ),
            ),
            addVertical(24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  StringConstants.formore.t(context),
                  style: TextStyles.body2(color: AppColors.app_primary_color),
                ),
                addHorizontal(5),
                SvgPicture.asset(ImageConstants.info),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget dropdown(BuildContext context,
      {required hinttext,
      required Function() onTap,
     required controller}) {
    return InputTextField(
      controller:  controller,
      // initialValue: initialValue,
      isfilled: true,
      readOnly: true,
      fillcolor: AppColors.white,
      hintText: hinttext,
      hintstyle:
          TextStyles.body4(color: AppColors.app_text_color.withOpacity(0.5)),
      contentPadding: EdgeInsets.symmetric(horizontal: 20),
      onTap: onTap,
      suffixIcon: Icon(Icons.keyboard_arrow_right),
      enableBorderColor: AppColors.white,
    );
  }
}

Widget titleHeading(String title) {
  return Padding(
    padding: const EdgeInsets.only(left: 8),
    child: Text(
      title,
      style: TextStyles.body2(),
    ),
  );
}
