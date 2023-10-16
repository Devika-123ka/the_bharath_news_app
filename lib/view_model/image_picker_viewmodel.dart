import 'package:flutter/material.dart';

class ImagePicker extends  ChangeNotifier {
XFile? _image;

  XFile? get image => _image;

  void setImage(XFile image) {
    _image = image;
    notifyListeners();
  }
}