import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../core/api_mixin.dart';
import '../../view_model/create_feed_viewmodel.dart';
import '../widget/appbar_widget.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

class SelectDistrict extends StatefulWidget with BaseContextHelpers{
  const SelectDistrict({super.key});
  @override
  State<SelectDistrict>createState(){
    return _SelectDistrictState();
  }
}
class _SelectDistrictState extends State<SelectDistrict>{
  @override
  Widget build(BuildContext context) {
    final addingpreferenceviewmodel=Provider.of<CreateFeedViewModel>(context);
   return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.selectDistricts.t(context),
        
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            SizedBox(height: 10,),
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
                itemBuilder: (context, index,) {
                  addingpreferenceviewmodel.filterDistricts();
                    final obj = addingpreferenceviewmodel.statesData[index];
                  final  selected=obj.districts.toString();
                 final isselected=addingpreferenceviewmodel.prefereddistvalueNotifier.value?.contains(selected);
                return ListTile(
                  title: Text(selected??""),
                  trailing:isselected!?  Icon(Icons.radio_button_on_outlined,color:
                   AppColors.app_text_color,):Icon(Icons.circle_outlined),
                  onTap: () {
                    setState(() {
                 if(isselected){
                  addingpreferenceviewmodel.prefereddistvalueNotifier.value?.remove(selected);
                 }else{
                   addingpreferenceviewmodel.prefereddistvalueNotifier.value?.add(selected);
                 }
                  print( addingpreferenceviewmodel.prefereddistvalueNotifier.value); 
                    });
                  },
                );
              },),
            )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationButton(
        text: StringConstants.save.t(context),
        onPressed: () {
           Navigator.pop(context);
        },
      ),
    );
  }
}