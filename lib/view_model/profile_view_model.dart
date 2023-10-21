import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/alert_dialog.dart';
import '../data/local_storage.dart';
import '../repository/profile_repository.dart';
import '../view/widget/loader.dart';
import 'image_picker_viewmodel.dart';

class ProfileViewModel extends ChangeNotifier {
  final profileRepository = ProfileRepository();
  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> genderNotifier = ValueNotifier(null);

  Future<void> profileUpdate(BuildContext context) async {
    final img = Provider.of<ImagedpSelector>(context,listen: false);
    final userId = await LocalStorage.getUserId();
    final payload = {
      'files': [
        await MultipartFile.fromFile(img.image?.path ?? '', filename: img.image?.path)
      ],
      'id': userId,
      'displayName': nameController.text,
      'gender': genderNotifier.value,
      'dateOfBirth': dateOfBirthController.text,
      'roleType': 'user',
      'email': emailController.text
    };

    showLoader("", context);
    final formData = convertMapToFormData(payload);
    final result = await profileRepository.profile(formData);
    hideLoader(context);
    if (result.status == 200) {}
  }
}
