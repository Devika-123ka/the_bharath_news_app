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

class StateSelection extends StatefulWidget with BaseContextHelpers {
  const StateSelection({super.key});
  @override
  State<StateSelection> createState() {
    return _StateSelectionState();
  }
}

class _StateSelectionState extends State<StateSelection> {
 /* void filterList(String query) {
  if (query.isNotEmpty) {
    setState(() {
      final  filteredList = CreateFeedViewModel().statesData
          .where((item) => item.state!.toLowerCase().startsWith(query.toLowerCase()))
          .toList();
    });
  } else {
    setState(() {
     final filteredList = List<String>.from(CreateFeedViewModel().statesData);
    });
  }
}*/
  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel = Provider.of<CreateFeedViewModel>(context);
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.selectState.t(context),
        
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
              /*onChange: (value) {
                filterList(value);
              },*/
              prefixIcon: Icon(
                Icons.search,
                size: 30,
                color: AppColors.searchcolor,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: addingpreferenceviewmodel.statesData.length,
                itemBuilder: (context,index,) {
                  final obj = addingpreferenceviewmodel.statesData[index];
                  final selected = obj.state;
                  final isselected = addingpreferenceviewmodel
                      .statevalueNotifier.value!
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
                              .statevalueNotifier.value!
                              .remove(selected);
                        } else {
                          addingpreferenceviewmodel
                              .statevalueNotifier.value!
                              .add(selected!);
                          addingpreferenceviewmodel
                              .filterDistricts(index);
                        }
                        print(addingpreferenceviewmodel
                            .statevalueNotifier.value);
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
