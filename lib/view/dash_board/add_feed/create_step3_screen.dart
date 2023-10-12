import 'package:flutter/material.dart';
import '../../../common/constants/app_colors.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../widget/appbar_widget.dart';
import '../../widget/button.dart';
import '../../widget/text_field.dart';

class FeedStepThree extends StatelessWidget with BaseContextHelpers{
  const FeedStepThree({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(title:'Create Feed/Poll'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            addVertical(80),
            title('Content - Title / Poll'),
            addVertical(8),
            Stack(
              children:[ InputTextField(
                              isfilled: true,
                               fillcolor: AppColors.white,
                                  keyboardType: TextInputType.emailAddress,
                                  hintText: 'Enter your feed title here',
                                  maxLines: 5,
                                  contentPadding: EdgeInsets.all(20),
                                  hintstyle: TextStyles.body2(
                                      color: AppColors.sub_title_color.withOpacity(0.4)),
                                  
                                  enableBorderColor: AppColors.white,
                                ),
                                Positioned(
                                  left:MediaQuery.of(context).size.width*0.68,
                                 bottom: MediaQuery.of(context).size.width*0.04,
                                  child: Text('12 Words'))
                                ]
            ), 
            addVertical(20),
            title('Feed Content - News Post / Poll'),
            addVertical(8),
             Stack(
              children:[ InputTextField(
                              isfilled: true,
                               fillcolor: AppColors.white,
                                  keyboardType: TextInputType.emailAddress,
                                  hintText: 'Enter your feed content here',
                                  maxLines: 9,
                                  contentPadding: EdgeInsets.all(20),
                                  hintstyle: TextStyles.body2(
                                      color: AppColors.sub_title_color.withOpacity(0.4)),
                                  
                                  enableBorderColor: AppColors.white,
                                ),
                                Positioned(
                                  left:MediaQuery.of(context).size.width*0.68,
                                 bottom: MediaQuery.of(context).size.width*0.04,
                                  child: Text('60 Words'))
                                ]
            ), 
          ],
        ),
      ),
      bottomNavigationBar: Container(
         color: AppColors.white,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 26),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Button(text: 'Save',width: getSize(context).width*0.4,),
            addHorizontal(10),
            Button(text: 'Preview',
           width: getSize(context).width*0.4,
            style: TextStyles.body1(
              fontSize: 18,color: AppColors.app_primary_color)
              ,primary: AppColors.white,)
          ],
        ),
      ),
      ),
    );
  }
  Widget title(String text){
     return Padding(
       padding: const EdgeInsets.only(left: 10),
       child: Text(text,style: TextStyles.body4(),),
     );
  }
}