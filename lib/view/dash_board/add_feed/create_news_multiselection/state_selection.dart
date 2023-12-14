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
class StateSelection extends StatefulWidget with BaseContextHelpers {
  StateSelection({super.key});
  @override
  State<StateSelection> createState() {
    return _StateSelectionState();
  }
}

class _StateSelectionState extends State<StateSelection> {
  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar:AppBar(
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
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
            ),
            SizedBox(height: 15),
            ListTile(
              title: Text(StringConstants.selectAll.t(context),style: TextStyles.body4(color: AppColors.border_color)),
              trailing: addingpreferenceviewmodel.isnewsstateselected
              //&&addingpreferenceviewmodel.states.length==addingpreferenceviewmodel.statevalueNotifier!.length
                  ? Icon(
                      Icons.check_box,
                      color: AppColors.app_text_color,
                    )
                  : Icon(Icons.check_box_outline_blank),
              onTap: () {
                setState(() {
                 addingpreferenceviewmodel.togglenewsstateselected();
                  if (addingpreferenceviewmodel.isnewsstateselected == true) {
                    addingpreferenceviewmodel.statevalueNotifier!.addAll(
                        addingpreferenceviewmodel.statesData
                            .map((e) => e.state ?? ""));
                  } else {
                    addingpreferenceviewmodel.statevalueNotifier!.clear();
                  }
                  print(addingpreferenceviewmodel.statevalueNotifier);
                });
              },
            ),
            Expanded(
              child: ListView.builder(
                itemCount: addingpreferenceviewmodel.statesData.length,
                itemBuilder: (
                  context,
                  index,
                ) {
                  final obj = addingpreferenceviewmodel.statesData[index];
                  final selected = obj.state;
                  final isselected = addingpreferenceviewmodel
                      .statevalueNotifier!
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
                          addingpreferenceviewmodel.statevalueNotifier!
                              .remove(selected);
                        } else {
                          addingpreferenceviewmodel.statevalueNotifier!
                              .add(selected!);
                        }
                        print(addingpreferenceviewmodel.statevalueNotifier);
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
          if(addingpreferenceviewmodel.statevalueNotifier!.isEmpty){
            showSnackBarMessage(context, StringConstants.pleaseSelectState.t(context));
          }else{
             addingpreferenceviewmodel.filterDistricts();
          addingpreferenceviewmodel.changeSelectedValues();
          Navigator.pop(context);
          addingpreferenceviewmodel.distvalueNotifier?.clear();
          addingpreferenceviewmodel.selectedDistrictValues.clear();
          }
        },
      ),
    );
  }
}
