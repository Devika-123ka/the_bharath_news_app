import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/common/constants/constantdata.dart';
import 'package:the_bharat_news_app/common/constants/text_styles.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';

import '../../../common/constants/app_colors.dart';

class ReportPopUpScreen extends StatelessWidget with BaseContextHelpers {
  ReportPopUpScreen({super.key});
  final ValueNotifier<String> selectedReports = ValueNotifier<String>('');
  @override
  Widget build(BuildContext context) {
    return Container(
      width: getSize(context).width * 0.7,
      height: getSize(context).height * 0.7,
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
                itemCount: constantData.reportsData.length,
                itemBuilder: (BuildContext context, int index) {
                  return ValueListenableBuilder<String>(
                    valueListenable: selectedReports,
                    builder: (context, value, child) {
                      final obj = constantData.reportsData[index];
                      return ListTile(
                        textColor: AppColors.app_text_color,
                        title: Text(obj),
                        leading: Radio(
                          value: obj,
                          groupValue: value,
                          onChanged: (selectedObj) {
                            selectedReports.value = selectedObj!;
                          },
                        ),
                      );
                    },
                  );
                }),
          ),
          Text(
              "If you are the copyright owner of this video and believe that it has been uploaded without your permission, please follow these directions to submit a copyright infringement notice.",
              style: TextStyles.body2(fontSize: 12,color: AppColors.error_message_color),),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(onPressed: () {
                Navigator.pop(context);
              }, child: Text("Cancle",style: TextStyles.body2(color: AppColors.blue),)),
              TextButton(onPressed: () {
                
              }, child: Text("Report",style: TextStyles.body2(color: AppColors.blue),))
            ],
          )
        ],
      ),
    );
  }
}
