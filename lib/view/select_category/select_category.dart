import 'package:flutter/material.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/appbar_widget.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

// ignore: must_be_immutable
class SelectedCategory extends StatelessWidget with BaseContextHelpers {
  SelectedCategory({super.key});
  final ValueNotifier<String> selectedCategory = ValueNotifier<String>('');
  List<String> category = [
    'Politics',
    'Sports',
    'Film',
    'Technology',
    'Health',
  ];
  TextEditingController searchController = TextEditingController();
  Set<String> selectedItems = Set<String>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.selectCategory.t(context),
        
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            addVertical(10),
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
                itemCount: category.length,
                itemBuilder: (context, index) {
                  return ValueListenableBuilder<String>(
                    valueListenable: selectedCategory,
                    builder: (context, value, child) {
                      final obj = category[index];
                      return ListTile(
                        textColor: AppColors.app_text_color,
                        title: Text(obj),
                        trailing: Radio(
                          value: obj,
                          groupValue: value,
                          onChanged: (selectedObj) {
                           selectedCategory.value = selectedObj!;
                          /* if (selectedItems.contains(item)) {
                                 selectedItems.remove(item);
                                      } else {
                           selectedItems.add(item);
                             }*/
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationButton(
        text: StringConstants.save.t(context),
        onPressed: () {},
      ),
    );
  }
}
