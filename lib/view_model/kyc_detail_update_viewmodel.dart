import 'package:flutter/material.dart';
import 'package:the_bharat_news_app/data/local_storage.dart';
import 'package:the_bharat_news_app/models/Entity/kyc_details_update_entity.dart';
import 'package:the_bharat_news_app/repository/feed_repository.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/feed_dilogue_boxes/kyc_pending_dialoguebox.dart';


class KycDetailsUpdate extends  ChangeNotifier {

final _kycUesrDetailsRepository=KycUesrDetailsRepository();
TextEditingController addressController = TextEditingController();
TextEditingController adarNoController = TextEditingController();
TextEditingController displayNameController = TextEditingController();

String?message;
Future<void> addallKycDetails(BuildContext context)async{
  final id= await LocalStorage.getId();
  final status=await LocalStorage.getKycStatus();
    final result = await _kycUesrDetailsRepository.addKycDetails(KycUserDetailsEntity(
      address:addressController.text ,
      adharNo:adarNoController.text ,
      dateOfBirth:"20-10-1996" ,
      displayName:displayNameController.text ,
      id: id,
      kycStatus: status,
      gender: "MALE",
     
    ));
    if(result.status==200){
      print(result.message);
      message=result.message??"";
      kycUpdated(context);
    
    }
    notifyListeners();
  }
}