import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/string_constants.dart';
import '../../../common/extenstions/string_extenstions.dart';
import '../../../common/constants/constantdata.dart';
import '../../../common/constants/text_styles.dart';
import '../../../core/api_mixin.dart';
import '../../../view_model/report_view_model.dart';
import '../../../common/constants/app_colors.dart';

class ReportPopUpScreen extends StatelessWidget with BaseContextHelpers {
  ReportPopUpScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final reportviewModel = Provider.of<ReportViewModel>(context);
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
                itemCount: constantData.reportsData.length,
                itemBuilder: (BuildContext context, int index) {
                  return ValueListenableBuilder<String>(
                    valueListenable: reportviewModel.selectedReports,
                    builder: (context, value, child) {
                      final obj = constantData.reportsData[index];
                      return InkWell(
                        splashColor: Colors.transparent,
                        onTap: () {
                             reportviewModel.selectedReports.value = obj;
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Radio(
                            activeColor: AppColors.blue,
                              hoverColor: AppColors.blue,
                              value: obj,
                              groupValue: value,
                              onChanged: (selectedObj) {
                                reportviewModel.selectedReports.value =
                                    selectedObj!;
                              },
                            ),
                            Text(obj)
                          ],
                        ),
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
          Padding(
            padding: const EdgeInsets.only(left: 5,top: 20),
            child: Text(
              StringConstants.aboutReportNews.t(context),
              style: TextStyles.body2(
                  fontSize: 12, color: AppColors.error_message_color),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    StringConstants.cancel.t(context),
                    style: TextStyles.body2(color: AppColors.blue),
            
                  )),
              TextButton(
                  onPressed: () {
                    reportviewModel.reportslist(context);
                  },
                  child: Text(
                    StringConstants.report.t(context).toUpperCase(),
                    style: TextStyles.body2(color: AppColors.blue),
                  ))
            ],
          )
        ],
      ),
    );
  }
}
