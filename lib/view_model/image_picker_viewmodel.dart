import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class ImageSelector extends  ChangeNotifier {
XFile? _image;

  XFile? get image => _image;

  get selectedImage => null;

  void setImage(XFile image) {
    _image = image;
    notifyListeners();
  }
void deleteImage() {
    _image = null;
    notifyListeners();
  }
  
}