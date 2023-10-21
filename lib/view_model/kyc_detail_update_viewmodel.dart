import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/data/local_storage.dart';
import 'package:the_bharat_news_app/models/Entity/kyc_details_update_entity.dart';

import 'package:the_bharat_news_app/view/dash_board/add_feed/feed_dilogue_boxes/kyc_pending_dialoguebox.dart';

import '../repository/create_feed_repository.dart';


class KycDetailsUpdate extends  ChangeNotifier {
final createFeedRepository=CreateFeedRepository();

TextEditingController addressController = TextEditingController();
TextEditingController adarNoController = TextEditingController();
TextEditingController displayNameController = TextEditingController();
TextEditingController dateOfBirthController = TextEditingController();
 ValueNotifier<String?> gendervalueNotifier = ValueNotifier(null);
final List<String> gender=["Male","Female","Other"];
String?message;
Future<void> addallKycDetails(BuildContext context)async{
  final id= await LocalStorage.getId();
  final status=await LocalStorage.getKycStatus();
    final result = await createFeedRepository.addKycDetails(KycUserDetailsEntity(
      address:addressController.text ,
      adharNo:adarNoController.text ,
      dateOfBirth:dateOfBirthController.text,
      displayName:displayNameController.text ,
      id: id,
      kycStatus: status,
      gender: gendervalueNotifier.value,
     
    ));
    if(result.status==200){
      print(result.message);
      message=result.message??"";
      kycUpdated(context);
    
    }
    notifyListeners();
  }
}