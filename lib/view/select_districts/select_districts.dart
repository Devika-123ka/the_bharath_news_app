import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../common/constants/app_colors.dart';
import '../../common/constants/string_constants.dart';
import '../../common/extenstions/string_extenstions.dart';
import '../../core/api_mixin.dart';
import '../widget/appbar_widget.dart';
import '../widget/bottom_navigation_bar_components.dart';
import '../widget/text_field.dart';

import '../../common/constants/route_constant.dart';

// ignore: must_be_immutable
class SelectDistrictsScreen extends StatelessWidget with BaseContextHelpers {
  SelectDistrictsScreen({super.key});
  final ValueNotifier<String> selectedDistrict = ValueNotifier<String>('');
  List<String> districts = [
    'Adilabad',
    'Bhadradri Kothagudem',
    'Hyderabad',
    'Jagtial',
    'Jangaon',
    'Jayashankar Bhupalapally',
    'Jogulamba Gadwal',
    'Kamareddy',
    'Karimnagar',
    'Khammam',
    'Kumuram Bheem',
    'Mahabubabad',
    'Mahabubnagar',
    'Mancherial',
    'Medak',
    'Medchal-Malkajgiri',
    'Nagarkurnool',
    'Nalgonda',
    'Nirmal',
    'Nizamabad',
    'Peddapalli',
    'Rajanna Sircilla',
    'Rangareddy',
    'Sangareddy',
    'Siddipet',
    'Suryapet',
    'Vikarabad',
    'Wanaparthy',
    'Warangal Rural',
    'Warangal Urban',
    'Yadadri Bhuvanagiri',
  ];
  TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.app_bgcolor,
      appBar: AppBarWidget(
        title: StringConstants.selectDistricts.t(context),
        onTap: () {
          
        },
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
                itemCount: districts.length,
                itemBuilder: (context, index) {
                  return ValueListenableBuilder<String>(
                    valueListenable: selectedDistrict,
                    builder: (context, value, child) {
                      final obj = districts[index];
                      return ListTile(
                        textColor: AppColors.app_text_color,
                        title: Text(obj),
                        trailing: Radio(
                          value: obj,
                          groupValue: value,
                          onChanged: (selectedObj) {
                            selectedDistrict.value = selectedObj!;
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
        onPressed: () {
          Navigator.pushNamed(context, RouteList.selectCategory);
        },
      ),
    );
  }
}
