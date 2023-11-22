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

class CategorySelection extends StatefulWidget with BaseContextHelpers {
  const CategorySelection({super.key});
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
      appBar: AppBarWidget(
        title: StringConstants.selectCategory.t(context),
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
              hintText: StringConstants.search,
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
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
                      .categoryvalueNotifier.value!
                      .contains(selected);
                  return ListTile(
                    title: Text(selected ?? ""),
                    trailing: isselected
                        ? Icon(
                            Icons.radio_button_on_outlined,
                            color: AppColors.app_text_color,
                          )
                        : Icon(Icons.circle_outlined),
                    onTap: () {
                      setState(() {
                        if (isselected) {
                          addingpreferenceviewmodel
                              .categoryvalueNotifier.value!
                              .remove(selected);
                        } else {
                          addingpreferenceviewmodel
                              .categoryvalueNotifier.value!
                              .add(selected!);
                        }
                        print(addingpreferenceviewmodel
                            .categoryvalueNotifier.value);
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
