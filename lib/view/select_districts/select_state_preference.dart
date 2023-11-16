import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../view_model/create_feed_viewmodel.dart';
import '../../../core/api_mixin.dart';
import '../../../common/constants/app_colors.dart';

class SelectStatePreference extends StatelessWidget with BaseContextHelpers {
  SelectStatePreference({super.key});
  @override
  Widget build(BuildContext context) {
    final selectstateviewModel = Provider.of<CreateFeedViewModel>(context);
    return Container(
      width: getSize(context).width * 2,
      height: getSize(context).height * 0.7,
      child: Column(
         mainAxisAlignment: MainAxisAlignment.start,
         crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ListView.builder(
                shrinkWrap: true,
                itemExtent: 55,
                padding: EdgeInsets.zero,
                itemCount: selectstateviewModel.statesData.length,
                itemBuilder: (BuildContext context, int index) {
                  return ValueListenableBuilder(
                    valueListenable: selectstateviewModel.preferedstatevalueNotifier,
                    builder: (context, value, child) {
                      final obj = selectstateviewModel.statesData[index];
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                       // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Radio(
                            hoverColor: AppColors.blue,
                            value: obj,
                            groupValue: value,
                            onChanged: (newvalue) {
                           if(selectstateviewModel.preferedstatevalueNotifier.value!.contains(newvalue)){
                             selectstateviewModel.preferedstatevalueNotifier.value!.remove(newvalue);
                           }else{
                            
                           }
                                  
                            },
                          ),
                          Text(obj.state??"")
                        ],
                      );
                      // ListTile(
                      //   contentPadding: EdgeInsets.zero,
                      //   textColor: AppColors.app_text_color,
                      //   title: Text(obj),
                      //   leading: Radio(
                      //     hoverColor: AppColors.blue,
                      //     value: obj,
                      //     groupValue: value,
                      //     onChanged: (selectedObj) {
                      //       reportviewModel.selectedReports.value =
                      //           selectedObj!;
                      //     },
                      //   ),
                      // );
                    },
                  );
                }),
          ),
        ],
      ),
    );
  }
}
