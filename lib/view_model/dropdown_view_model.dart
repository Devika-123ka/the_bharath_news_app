import 'package:flutter/widgets.dart';

class DropDownViewModel with ChangeNotifier {
  final List<String> gender = ["Male", "Female", "Other"];
  final List<String> categotyList = [
    'Politics',
    'Sports',
    'Film',
    'Technology',
    'Health'
  ];
  final List<String> district = ['Hanamkonda', 'Hyderabad'];
  final List<String> state = ['Telangana', 'Andhra Pradesh'];
  final List<String> image = ["Image", "VideoLink"];
  final List<String> newfeed = ["New Feed", "Pole"];
  ValueNotifier<String?> gendervalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> categoryvalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> statevalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> distvalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> imagevalueNotifier = ValueNotifier(null);
  ValueNotifier<String?> newfeedvalueNotifier = ValueNotifier(null);
}
