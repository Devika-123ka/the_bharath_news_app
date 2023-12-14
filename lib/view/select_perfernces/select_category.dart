import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/sucess_alert_dialog.dart';
import '../../common/constants/text_styles.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../core/api_mixin.dart';
import '../../view_model/create_feed_viewmodel.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

// ignore: must_be_immutable
class SelectCategory extends StatefulWidget with BaseContextHelpers {
   SelectCategory({super.key});
  @override
  State<SelectCategory> createState() {
    return _SelectCategoryState();
  }
}

class _SelectCategoryState extends State<SelectCategory> {
  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBar(
         automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        title: Text(
          StringConstants.selectCategory.t(context),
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
                addingpreferenceviewmodel.category;
              }else{
              addingpreferenceviewmodel.filtercategoryPreferenceData(value);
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
                    trailing:addingpreferenceviewmodel.iscategoryselected
                    //&&addingpreferenceviewmodel.category.length==addingpreferenceviewmodel.preferedCategoryValueNotifier!.length
                        ? Icon(
                            Icons.check_box,
                            color: AppColors.app_text_color,
                          )
                        : Icon(Icons.check_box_outline_blank),
                    onTap: () {
                      setState(() {
                       addingpreferenceviewmodel.togglecategoryselected();
                        if (addingpreferenceviewmodel.iscategoryselected==true) {
                          addingpreferenceviewmodel
                              .preferedCategoryValueNotifier!
                              .addAll(addingpreferenceviewmodel.categoryData.map((e) => e.categoryName??""));
                        } else {
                          addingpreferenceviewmodel
                              .preferedCategoryValueNotifier!
                              .clear();
                        }
                        print(addingpreferenceviewmodel
                            .preferedCategoryValueNotifier);
                      });
                    },
                  ),
            Expanded(
              child: ListView.builder(
                itemCount: addingpreferenceviewmodel.categoryData.length,
                itemBuilder: (
                  context,
                  index,
                ) {
                  final obj = addingpreferenceviewmodel.categoryData[index];
                  final selected = obj.categoryName;
                  final isselected = addingpreferenceviewmodel
                      .preferedCategoryValueNotifier!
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
                          addingpreferenceviewmodel
                              .preferedCategoryValueNotifier!
                              .remove(selected);
                        } else {
                          addingpreferenceviewmodel
                              .preferedCategoryValueNotifier!
                              .add(selected!);
                        }
                        print(addingpreferenceviewmodel
                            .preferedCategoryValueNotifier);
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
          if(addingpreferenceviewmodel.preferedCategoryValueNotifier!.isEmpty){
            showSnackBarMessage(context, StringConstants.pleaseSelectCategory.t(context));
          }else{
           addingpreferenceviewmodel.changePerfernceValues();
          Navigator.pop(context);
          }
          },
      ),
    );
  }
}
