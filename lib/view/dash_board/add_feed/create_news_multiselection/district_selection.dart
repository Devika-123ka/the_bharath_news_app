import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../utils/sucess_alert_dialog.dart';
import '../../../../common/constants/text_styles.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../core/api_mixin.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../widget/bottom_navigation_bar_components.dart';
import '../../../widget/text_field.dart';

// ignore: must_be_immutable
class DistrictSelection extends StatefulWidget with BaseContextHelpers {
  DistrictSelection({super.key});
  @override
  State<DistrictSelection> createState() {
    return _DistrictSelectionState();
  }
}

class _DistrictSelectionState extends State<DistrictSelection> {
  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBar(
         automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        title: Text(
          StringConstants.selectDistricts.t(context),
          style: TextStyles.subtitle(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            InputTextField(
              titleColor: AppColors.app_text_color,
              hintText: StringConstants.searchh.t(context),
              onChange: (value) {
                if (value.isEmpty) {
                  addingpreferenceviewmodel.newsDistrictData;
                } else {
                  addingpreferenceviewmodel.filterDistrictsSelectionData(value);
                }
              },
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            ListTile(
              title: Text(StringConstants.selectAll.t(context),style: TextStyles.body4(color: AppColors.border_color)),
              trailing:addingpreferenceviewmodel.isnewsdistrictselected
              //&&addingpreferenceviewmodel.newsDistrictData.length==addingpreferenceviewmodel.distvalueNotifier!.length
                  ? Icon(
                      Icons.check_box,
                      color: AppColors.app_text_color,
                    )
                  : Icon(Icons.check_box_outline_blank),
              onTap: () {
                setState(() {
                 addingpreferenceviewmodel.togglenewsdistrictselected();
                  if (addingpreferenceviewmodel.isnewsdistrictselected == true) {
                    addingpreferenceviewmodel.distvalueNotifier!.addAll(
                        addingpreferenceviewmodel.newsDistrictData
                            .map((e) => e));
                  } else {
                    addingpreferenceviewmodel.distvalueNotifier!.clear();
                  }
                  print(addingpreferenceviewmodel.distvalueNotifier);
                });
              },
            ),
            Expanded(
              child: ListView.builder(
                itemCount: addingpreferenceviewmodel.newsDistrictData.length,
                itemBuilder: (
                  context,
                  index,
                ) {
                  final obj = addingpreferenceviewmodel.newsDistrictData[index];
                  final isselected = addingpreferenceviewmodel.distvalueNotifier
                      ?.contains(obj);
                  return ListTile(
                    title: Text(obj),
                    trailing: isselected ?? false
                        ? Icon(
                            Icons.check_box,
                            color: AppColors.app_text_color,
                          )
                        : Icon(Icons.check_box_outline_blank),
                    onTap: () {
                      setState(() {
                        if (isselected ?? false) {
                          addingpreferenceviewmodel.distvalueNotifier
                              ?.remove(obj);
                        } else {
                          addingpreferenceviewmodel.distvalueNotifier?.add(obj);
                        }
                        print(addingpreferenceviewmodel.distvalueNotifier);
                      });
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationButton(
        text: StringConstants.save.t(context),
        onPressed: () {
          if(addingpreferenceviewmodel.distvalueNotifier!.isEmpty){
            showSnackBarMessage(context, StringConstants.pleaseSelectDistrict.t(context));
          }else{
            addingpreferenceviewmodel.changeSelectedValues();
          Navigator.pop(context);
          }
        },
      ),
    );
  }
}
