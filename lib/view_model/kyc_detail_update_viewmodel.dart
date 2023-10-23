import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/data/local_storage.dart';
import 'package:the_bharat_news_app/models/Entity/kyc_details_update_entity.dart';
import 'package:the_bharat_news_app/repository/profile_repository.dart';

import 'package:the_bharat_news_app/view/dash_board/add_feed/feed_dilogue_boxes/kyc_pending_dialoguebox.dart';

import '../models/Entity/get_profile_entity.dart';
import '../repository/create_feed_repository.dart';

/*
Kyc status : //Pending,Approve,Reject,Join

Pending: The user status is pending show the alert box with pendig status message
Reject: The user status is Reject show the alert box with Reject status message
Join: Give the accees to user to Add the aadhar details as per the aadhar card
Approve" The user status is Approve To allow the user create the news/pols from mobile app

 */
class KycDetailsUpdate extends ChangeNotifier {
  final createFeedRepository = CreateFeedRepository();
  final profileRepository = ProfileRepository();

  TextEditingController addressController = TextEditingController();
  TextEditingController adarNoController = TextEditingController();
  TextEditingController displayNameController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> gendervalueNotifier = ValueNotifier(null);

  String? message;
  String? kysstatus;
  Future<void> addallKycDetails(BuildContext context) async {
    final id = await LocalStorage.getId();
    // final status = await LocalStorage.getKycStatus();
    final result =
        await createFeedRepository.addKycDetails(KycUserDetailsEntity(
      address: addressController.text,
      adharNo: adarNoController.text,
      dateOfBirth: dateOfBirthController.text,
      displayName: displayNameController.text,
      id: id,
      kycStatus:
          "Pending", // after user enter the aadhar details need to sent the "Pending" status in Api Call
      gender: gendervalueNotifier.value,
    ));
    if (result.status == 200) {
      print(result.message);
      message = result.message ?? "";
      kycUpdated(context);
      getProfileDetails();
    }
    notifyListeners();
  }

  Future<void> getProfileDetails() async {
    return;
    final userId = await LocalStorage.getUserId();
    final result =
        await profileRepository.getProfile(GetProfileEntity(id: userId));
    if (result.status == 200) {
      kysstatus = result.response?.kycStatus ?? "";
      print(result.response?.kycStatus ?? "");
    }
    notifyListeners();
  }
}
