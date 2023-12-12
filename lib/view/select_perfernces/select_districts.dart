import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/sucess_alert_dialog.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../core/api_mixin.dart';
import '../../view_model/create_feed_viewmodel.dart';
import '../widget/appbar_widget.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

// ignore: must_be_immutable
class SelectDistrict extends StatefulWidget with BaseContextHelpers {
 SelectDistrict({super.key});
  @override
  State<SelectDistrict> createState() {
    return _SelectDistrictState();
  }
}

class _SelectDistrictState extends State<SelectDistrict> {
  
 /* void filterList(String query) {
  if (query.isNotEmpty) {
    setState(() {
      final  filteredList = CreateFeedViewModel().multiDistrictData
          .where((item) => item.toLowerCase().startsWith(query.toLowerCase()))
          .toList();
    });
  } else {
    setState(() {
     final filteredList = List<String>.from(CreateFeedViewModel().multiDistrictData);
    });
  }
}*/
  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.selectDistricts.t(context),
        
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
                addingpreferenceviewmodel.multiDistrictData;
              }else{
              addingpreferenceviewmodel.filterDistrictsPreferenceData(value);
              }
              },
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
            ),
            SizedBox(height: 15),
            ListTile(
                    title: Text('Select All',style: TextStyles.body4(color: AppColors.border_color)),
                    trailing:addingpreferenceviewmodel.isdistrictselected&&addingpreferenceviewmodel.multiDistrictData.length==addingpreferenceviewmodel.preferedDistValueNotifier!.length
                        ? Icon(
                            Icons.check_box,
                            color: AppColors.app_text_color,
                          )
                        : Icon(Icons.check_box_outline_blank),
                    onTap: () {
                      setState(() {
                      addingpreferenceviewmodel.toggledistrictselected();
                        if (addingpreferenceviewmodel.isdistrictselected==true) {
                          addingpreferenceviewmodel
                              .preferedDistValueNotifier!
                              .addAll(addingpreferenceviewmodel.multiDistrictData.map((e) => e));
                        } else {
                          addingpreferenceviewmodel
                              .preferedDistValueNotifier!
                              .clear();
                        }
                        print(addingpreferenceviewmodel
                            .preferedDistValueNotifier);
                      });
                    },
                  ),
            Expanded(
              child: ListView.builder(
                itemCount: addingpreferenceviewmodel.multiDistrictData.length,
                itemBuilder: (context,index,) {
                  final obj = addingpreferenceviewmodel.multiDistrictData[index];
                  final isselected = addingpreferenceviewmodel
                      .preferedDistValueNotifier?.contains(obj);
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
                        if (isselected??false) {
                          addingpreferenceviewmodel
                              .preferedDistValueNotifier
                              ?.remove(obj);
                        } else {
                          addingpreferenceviewmodel
                              .preferedDistValueNotifier
                              ?.add(obj);
                        }
                        print(addingpreferenceviewmodel
                            .preferedDistValueNotifier);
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
          if(addingpreferenceviewmodel.preferedDistValueNotifier!.isEmpty){
            showSnackBarMessage(context, StringConstants.pleaseSelectDistrict.t(context));
          }else{
         addingpreferenceviewmodel.changePerfernceValues();
          Navigator.pop(context);
          }
        },
      ),
    );
  }
}
