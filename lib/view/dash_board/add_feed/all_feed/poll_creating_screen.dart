import 'package:flutter/material.dart';

import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../core/api_mixin.dart';
import '../../../widget/button.dart';

class CreatedPoll extends StatelessWidget with BaseContextHelpers {
  CreatedPoll({super.key});
  final ValueNotifier<int> selecteButtonNotifier = ValueNotifier<int>(0);
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: selecteButtonNotifier,
        builder: (context, value, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Button(
                        width: (getSize(context).width * 0.4 + 10),
                        buttonHeight: (getSize(context).height * 0.03 + 10),
                        text: StringConstants.active.t(context),
                        btnTxtColor: value == 0
                            ? AppColors.white
                            : AppColors.app_primary_color,
                        primary: value == 0
                            ? AppColors.app_primary_color
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                        onPressed: () {
                          
                          selecteButtonNotifier.value = 0;
                        },
                      ),
                      addHorizontal(5),
                      Button(
                        width: (getSize(context).width * 0.4 + 10),
                        buttonHeight: (getSize(context).height * 0.03 + 10),
                        fontSize: 16,
                        text: StringConstants.inActive.t(context),
                        btnTxtColor: value == 1
                            ? AppColors.white
                            : AppColors.app_primary_color,
                        primary: value == 1
                            ? AppColors.app_primary_color
                            : AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                        onPressed: () {
                          selecteButtonNotifier.value = 1;
                        },
                      ),
                    ],
                  ),
                ),
                
              ],
            ),
          );
        });
  }
}
