import 'package:flutter/material.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/app_colors.dart';
import '../../../core/api_mixin.dart';
import '../../widget/button.dart';

class CreatedFeed extends StatelessWidget with BaseContextHelpers{
   CreatedFeed({super.key});
   final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);
  @override
  Widget build(BuildContext context) {
 return ValueListenableBuilder(
   valueListenable: selecteButtonNotifier,
              builder: (context, value, child){
            return Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Row(children: [
                       Button(
                     width: getSize(context).width * 0.4,
                    buttonHeight: getSize(context).height * 0.05,
                    text: StringConstants.active.t(context),
                    btnTxtColor:value==0? AppColors.white:AppColors.app_primary_color,
                    primary: value == 0
                      ? AppColors.app_primary_color
                       : AppColors.white,
                       borderRadius: BorderRadius.circular(10),
                         onPressed: () {
                        selecteButtonNotifier.value = 0;
                            },
                              ),
                              addHorizontal(5),
                              Button(
                                width: getSize(context).width * 0.4,
                                buttonHeight: getSize(context).height * 0.05,
                                fontSize: 16,
                                text:StringConstants.inActive.t(context),
                                btnTxtColor:value==1? AppColors.white:AppColors.app_primary_color,
                                primary: value == 1
                                    ? AppColors.app_primary_color
                                    : AppColors.white,
                                borderRadius: BorderRadius.circular(10),
                                onPressed: () {
                                  selecteButtonNotifier.value = 1;
                                },
                              ),
                    ],
                   
                    ),
                  ),
             
                ],
               ),
            );}
 );
  }
}