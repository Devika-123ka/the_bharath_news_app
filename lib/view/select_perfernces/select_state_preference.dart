import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../common/constants/text_styles.dart';
import '../../utils/sucess_alert_dialog.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../core/api_mixin.dart';
import '../../view_model/create_feed_viewmodel.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

// ignore: must_be_immutable
class SelectStatePreference extends StatefulWidget with BaseContextHelpers {
   SelectStatePreference({super.key});
  @override
  State<SelectStatePreference> createState() {
    return _SelectStatePreferenceState();
  }
}

class _SelectStatePreferenceState extends State<SelectStatePreference> {
  
  @override
  Widget build(BuildContext context) {
    final addingPreferenceViewModel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBar(
         automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        title: Text(
          StringConstants.selectState.t(context),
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
              if(value.isEmpty){
                addingPreferenceViewModel.states;
              }else{
              addingPreferenceViewModel.filterstatesPreferenceData(value);
              }
              },
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
            ),
            SizedBox(height: 15,),
            ListTile(
                    title: Text(StringConstants.selectAll.t(context),style: TextStyles.body4(color: AppColors.border_color)),
                    trailing:addingPreferenceViewModel.isselected
                    //&&addingPreferenceViewModel.states.toString()==addingPreferenceViewModel.preferedStateValueNotifier.toString()
                        ? Icon(
                            Icons.check_box,
                            color: AppColors.app_text_color,
                          )
                        :Icon(Icons.check_box_outline_blank),
                    onTap: () {
                      setState(() {
                       addingPreferenceViewModel.toggleselected();
                        if (addingPreferenceViewModel.isselected==true) {
                          addingPreferenceViewModel
                              .preferedStateValueNotifier!
                              .addAll(addingPreferenceViewModel.statesData.map((e) => e.state??""));
                        } else {
                          addingPreferenceViewModel
                              .preferedStateValueNotifier!
                              .clear();
                        }
                        print(addingPreferenceViewModel
                            .preferedStateValueNotifier);
                      });
                    },
                  ),
            Expanded(
              child: ListView.builder(
                itemCount: addingPreferenceViewModel.statesData.length,
                itemBuilder: (context,index) {
                  final obj = addingPreferenceViewModel.statesData[index];
                  final selected = obj.state;
                  final isselected = addingPreferenceViewModel
                      .preferedStateValueNotifier!
                      .contains(selected);
                  return ListTile(
                    title: Text(selected ?? ""),
                    trailing: isselected
                        ? Icon(
                            Icons.check_box,
                            color: AppColors.app_text_color,
                          )
                        : Icon(Icons.check_box_outline_blank),
                    onTap: () {
                      setState(() {
                        if (isselected) {
                          addingPreferenceViewModel
                              .preferedStateValueNotifier!
                              .remove(selected);
                        } else {
                          addingPreferenceViewModel
                              .preferedStateValueNotifier!
                              .add(selected!);
                        }
                        print(addingPreferenceViewModel
                            .preferedStateValueNotifier);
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
          if(addingPreferenceViewModel.preferedStateValueNotifier!.isEmpty){
            showSnackBarMessage(context, StringConstants.pleaseSelectState.t(context));
          }else{
        addingPreferenceViewModel.filterPerferncesDistricts();
          addingPreferenceViewModel.changePerfernceValues();
          Navigator.pop(context);
          addingPreferenceViewModel.preferedDistValueNotifier?.clear();
          addingPreferenceViewModel.districtPerferenceValues.clear();
          }
        },
      ),
    );
  }
}
