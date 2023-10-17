import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/image_constants.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/constants/text_styles.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/dropdown_view_model.dart';
import '../../widget/appbar_widget.dart';
import '../../widget/button.dart';
import '../../widget/drop_down_component.dart';

class SelectNewsPreference extends StatelessWidget with BaseContextHelpers {
  const SelectNewsPreference({super.key});

  @override
  Widget build(BuildContext context) {
       final dropdownviewModel = Provider.of<DropDownViewModel>(context);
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
             ValueListenableBuilder(valueListenable:dropdownviewModel.statevalueNotifier ,
                         builder: (context,value,child)=>
                         
                        CustomDropDown(
                          value:value,
                          items: dropdownviewModel.state.map((e) =>
                         DropdownMenuItem<String>(child: Text(e),value: e,)).toList(), 
                         hintText: StringConstants.selectDistricts.t(context),
                         hintstyle: TextStyles.body2(
                                  color: AppColors.app_text_color,
                                  fontSize: 14), 
                                  onChanged: (v) { 
                                    dropdownviewModel.statevalueNotifier.value=v as String?;
                                   },
                        )
                        ),
          
            addVertical(10),
            titleHeading(
              StringConstants.selectDistricts.t(context),
            ),
            addVertical(8),
             ValueListenableBuilder(valueListenable:dropdownviewModel.distvalueNotifier ,
                         builder: (context,value,child)=>
                         
                        CustomDropDown(
                          value:value,
                          items: dropdownviewModel.district.map((e) =>
                         DropdownMenuItem<String>(child: Text(e),value: e,)).toList(), 
                         hintText: StringConstants.hanamkondahyderabad.t(context),
                         hintstyle: TextStyles.body2(
                                  color: AppColors.app_text_color,
                                  fontSize: 14), 
                                  onChanged: (v) { 
                                    dropdownviewModel.distvalueNotifier.value=v as String?;
                                   },
                        )
                        ),
           
            addVertical(10),
            titleHeading(
              StringConstants.selectCategory.t(context),
            ),
            addVertical(8),
             ValueListenableBuilder(valueListenable:dropdownviewModel.categoryvalueNotifier ,
                         builder: (context,value,child)=>
                         
                        CustomDropDown(
                          value:value,
                          items: dropdownviewModel.categotyList.map((e) =>
                         DropdownMenuItem<String>(child: Text(e),value: e,)).toList(), 
                         hintText: StringConstants.politicsSports.t(context),
                         hintstyle: TextStyles.body2(
                                  color: AppColors.app_text_color,
                                  fontSize: 14), 
                                  onChanged: (v) { 
                                    dropdownviewModel.categoryvalueNotifier.value=v as String?;
                                   },
                        )
                        ),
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

  Widget titleHeading(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(title, style: TextStyles.body2(),
      
      ),
      
    );
  }
}
