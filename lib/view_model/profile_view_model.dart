import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/models/Entity/get_profile_entity.dart';

import '../utils/sucess_alert_dialog.dart';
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
    notifyListeners();
  }

  Future<void> GetProfileDetails(BuildContext context)async{
     final userId = await LocalStorage.getUserId();
    final result = await profileRepository.getProfile(GetProfileEntity(id: userId));
    if(result.status ==200){
      emailController.text=result.response?.email??"";
      
      
    }
    
  }
}
