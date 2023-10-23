import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/image_constants.dart';
import 'package:the_bharat_news_app/models/Entity/get_profile_entity.dart';

import '../common/constants/app_colors.dart';
import '../common/constants/text_styles.dart';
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
  TextEditingController phonenoController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> genderNotifier = ValueNotifier(null);
  ProfileViewModel() {
    getProfileDetails();
  }
  Future<void> profileUpdate(BuildContext context) async {
    //final img = Provider.of<ImagedpSelector>(context, listen: false);
    final userId = await LocalStorage.getUserId();
    final payload = {
      // 'files': [
      //  await  MultipartFile.fromFile(img.image?.path ?? '',
      //       filename: img.image?.path)
      // ],
      'id': userId,
      'displayName': nameController.text,
      'gender': genderNotifier.value,
      'dateOfBirth': dateOfBirthController.text,
      // 'roleType': 'user',
      'email': emailController.text
    };

    showLoader("", context);
    final formData = convertMapToFormData(payload);
    final result = await profileRepository.profile(formData);
    hideLoader(context);
    if (result.status == 200) {
      getProfileDetails();
      showDialog(
          context: context,
          builder: (_) {
            return AlertDialog(
              title: Padding(
                padding: const EdgeInsets.all(12.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.9,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(ImageConstants.sucessimg,
                          width: MediaQuery.of(context).size.width * 0.2),
                      Text(
                        "Profile Updated Successfully",
                        style: TextStyles.body1(
                            color: AppColors.searchcolor, fontSize: 20),
                      ),
                      Text(
                        "You can edit anytime if you need.",
                        style:
                            TextStyles.body2(color: AppColors.sub_title_color),
                      )
                    ],
                  ),
                ),
              ),
            );
          });
    }
    notifyListeners();
  }

  Future<void> getProfileDetails() async {
    final userId = await LocalStorage.getUserId();
    final result =
        await profileRepository.getProfile(GetProfileEntity(id: userId));
    if (result.status == 200) {
      emailController.text = result.response?.email ?? "";
      nameController.text = result.response?.displayName ?? "";
      phonenoController.text = result.response?.phoneNumber ?? "";
      dateOfBirthController.text = result.response?.dateOfBirth ?? "";
    }
    notifyListeners();
  }
}
