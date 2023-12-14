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
class CategorySelection extends StatefulWidget with BaseContextHelpers {
  CategorySelection({super.key});
  @override
  State<CategorySelection> createState() {
    return _CategorySelectionState();
  }
}

class _CategorySelectionState extends State<CategorySelection> {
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
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
            ),
            SizedBox(height: 15),
            ListTile(
              title: Text(StringConstants.selectAll.t(context),style: TextStyles.body4(color: AppColors.border_color)),
              trailing:addingpreferenceviewmodel.isnewscategoryselected
              //&&addingpreferenceviewmodel.category.length==addingpreferenceviewmodel.categoryvalueNotifier!.length
                  ? Icon(
                      Icons.check_box,
                      color: AppColors.app_text_color,
                    )
                  : Icon(Icons.check_box_outline_blank),
              onTap: () {
                setState(() {
                 addingpreferenceviewmodel.togglenewscategoryselected();
                  if (addingpreferenceviewmodel.isnewscategoryselected == true) {
                    addingpreferenceviewmodel.categoryvalueNotifier!.addAll(
                        addingpreferenceviewmodel.categoryData
                            .map((e) => e.categoryName ?? ""));
                  } else {
                    addingpreferenceviewmodel.categoryvalueNotifier!.clear();
                  }
                  print(addingpreferenceviewmodel.categoryvalueNotifier);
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
                      .categoryvalueNotifier!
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
                          addingpreferenceviewmodel.categoryvalueNotifier!
                              .remove(selected);
                        } else {
                          addingpreferenceviewmodel.categoryvalueNotifier!
                              .add(selected!);
                        }
                        print(addingpreferenceviewmodel.categoryvalueNotifier);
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
          if(addingpreferenceviewmodel.categoryvalueNotifier!.isEmpty){
            showSnackBarMessage(context, StringConstants.pleaseSelectCategory.t(context));
          }else{
            addingpreferenceviewmodel.changeSelectedValues();
          Navigator.pop(context);
          }
        },
      ),
    );
  }
}
