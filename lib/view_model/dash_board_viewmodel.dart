import 'package:flutter/material.dart';

class DashBoardViewModel extends ChangeNotifier {
  int screenIndex = 2; 
  int get fetchCurrentScreenIndex => screenIndex;

  void updateScreenIndex(int newIndex) {
    screenIndex = newIndex;
    notifyListeners(); 
  }
}
