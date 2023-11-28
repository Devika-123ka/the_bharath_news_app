import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../common/extenstions/string_extenstions.dart';
import '../../../../common/constants/app_colors.dart';
import '../../../../common/constants/string_constants.dart';
import '../../../../core/api_mixin.dart';
import '../../../../view_model/create_feed_viewmodel.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bottom_navigation_bar_components.dart';
import '../../../widget/text_field.dart';

class DistrictSelection extends StatefulWidget with BaseContextHelpers {
  DistrictSelection({super.key});
  bool isselected=false;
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
                addingpreferenceviewmodel.newsDistrictData;
              }else{
              addingpreferenceviewmodel.filterDistrictsSelectionData(value);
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
                    title: Text('Select All'),
                    trailing:widget.isselected
                        ? Icon(
                            Icons.check_box,
                            color: AppColors.app_text_color,
                          )
                        : Icon(Icons.check_box_outline_blank),
                    onTap: () {
                      setState(() {
                        widget.isselected=true;
                        if (widget.isselected==true) {
                          addingpreferenceviewmodel
                              .distvalueNotifier!
                              .addAll(addingpreferenceviewmodel.newsDistrictData.map((e) => e));
                        } else {
                          addingpreferenceviewmodel
                              .distvalueNotifier!
                              .remove(addingpreferenceviewmodel.newsDistrictData.map((e) => e));
                        }
                        print(addingpreferenceviewmodel
                            .distvalueNotifier);
                      });
                    },
                  ),
            Expanded(
              child: ListView.builder(
                itemCount: addingpreferenceviewmodel.newsDistrictData.length,
                itemBuilder: (context,index,) {
                  final obj = addingpreferenceviewmodel.newsDistrictData[index];
                  final isselected = addingpreferenceviewmodel
                      .distvalueNotifier?.contains(obj);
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
                              .distvalueNotifier
                              ?.remove(obj);
                        } else {
                          addingpreferenceviewmodel
                              .distvalueNotifier
                              ?.add(obj);
                        }
                        print(addingpreferenceviewmodel
                            .distvalueNotifier);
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
          addingpreferenceviewmodel.changeSelectedValues();
          Navigator.pop(context);
        },
      ),
    );
  }
}
