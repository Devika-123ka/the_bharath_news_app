import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view_model/create_feed_viewmodel.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/appbar_widget.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

// ignore: must_be_immutable
class SelectedState extends StatelessWidget with BaseContextHelpers {
  SelectedState({super.key});
  /*final ValueNotifier<String> selectedState = ValueNotifier<String>('');
  List<String> states = [
    'Andhra Pradesh',
    "Telangana"
  ];*/
  TextEditingController searchController = TextEditingController();
  Set<String> selectedItems = Set<String>();

  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel=Provider.of<CreateFeedViewModel>(context);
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
                itemCount: addingpreferenceviewmodel.statesData.length,
                itemBuilder: (context, index) {
                  final obj = addingpreferenceviewmodel.statesData[index];
                  return ValueListenableBuilder(
                    valueListenable: addingpreferenceviewmodel.preferedstatevalueNotifier,
                    builder: (context, preferedstatevalueNotifierValues,_) {   
                      return ListTile(
                        textColor: AppColors.app_text_color,
                        title: Text(obj.state??""),
                        trailing: Radio(
                          hoverColor: AppColors.app_secondary_color,
                          value:obj ,
                          groupValue: preferedstatevalueNotifierValues!.isNotEmpty? preferedstatevalueNotifierValues.last: null,
                          onChanged: (value) {
                           if (preferedstatevalueNotifierValues.contains(value)) {
                              preferedstatevalueNotifierValues.remove(value);
                              print('removed');
                            } else {
                             preferedstatevalueNotifierValues.add(preferedstatevalueNotifierValues.first);
                             print('added');
                               }
                            addingpreferenceviewmodel. preferedstatevalueNotifier.value = List.from(preferedstatevalueNotifierValues);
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
