import 'package:flutter/material.dart';

class ProfileViewModel extends ChangeNotifier {
  
  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> genderNotifier = ValueNotifier(null);
  
}