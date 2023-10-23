import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/data/local_storage.dart';
import 'package:the_bharat_news_app/models/Entity/kyc_details_update_entity.dart';
import 'package:the_bharat_news_app/repository/profile_repository.dart';

import 'package:the_bharat_news_app/view/dash_board/add_feed/feed_dilogue_boxes/kyc_pending_dialoguebox.dart';

import '../models/Entity/get_profile_entity.dart';
import '../repository/create_feed_repository.dart';

//Pending,Approve,Reject,Join
/* 
join- go to join screen
pending-go to alertdialoguebox that shows pending
reject-go to alertdialoguebox that shows reject
approve-go to alertdialogue box that shows approved and then go to create screen
 */
class KycDetailsUpdate extends  ChangeNotifier {
final createFeedRepository=CreateFeedRepository();
final profileRepository=ProfileRepository();

TextEditingController addressController = TextEditingController();
TextEditingController adarNoController = TextEditingController();
TextEditingController displayNameController = TextEditingController();
TextEditingController dateOfBirthController = TextEditingController();
 ValueNotifier<String?> gendervalueNotifier = ValueNotifier(null);

String?message;
String? kycstatus='Join';
Future<void> addallKycDetails(BuildContext context)async{
  final id= await LocalStorage.getId();

    final result = await createFeedRepository.addKycDetails(KycUserDetailsEntity(
      address:addressController.text ,
      adharNo:adarNoController.text ,
      dateOfBirth:dateOfBirthController.text,
      displayName:displayNameController.text ,
      id: id,
      kycStatus: 'Pending',
      gender: gendervalueNotifier.value,
     
    ));
    if(result.status==200){
      print(result.message);
      message=result.message??"";
      kycUpdated(context);
    
    }
    notifyListeners();
  }
  Future<void> getProfileDetails() async {
    return;
    final userId = await LocalStorage.getUserId();
    final result =
        await profileRepository.getProfile(GetProfileEntity(id: userId));
    if (result.status == 200) {
      print(result.response?.kycStatus??"");
      kycstatus = result.response?.kycStatus ?? "";
     
    }
    notifyListeners();
}}