/*import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../core/api_mixin.dart';
import '../widget/appbar_widget.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

class SelectStatePreference extends StatefulWidget with BaseContextHelpers{
  const SelectStatePreference({super.key});
  @override
  State<SelectStatePreference>createState(){
    return _SelectStatePreferenceState();
  }
}
class _SelectStatePreferenceState extends State<SelectStatePreference>{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.selectCategory.t(context),
        
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            SizedBox(height: 10,),
            InputTextField(
              titleColor: AppColors.app_text_color,
              hintText: StringConstants.search,
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
            ),
            ListView.builder(
              itemCount: 2,
              itemBuilder: (context, index) {
              return ListTile(
                title: Text(''),
                trailing: Icon(Icons.circle_outlined)
                //Icon(Icons.radio_button_on_outlined,color: AppColors.app_text_color,),

              );
            },)
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationButton(
        text: StringConstants.save.t(context),
        onPressed: () {},
      ),
    );
  }
}*/