import 'package:flutter/material.dart';
import '../common/constants/route_constant.dart';
import '../data/local_storage.dart';
import '../models/Entity/kyc_details_update_entity.dart';
import '../models/Entity/kyc_role_type_entity.dart';
import '../repository/profile_repository.dart';
import '../utils/sucess_alert_dialog.dart';
import '../models/Entity/get_profile_entity.dart';
import '../repository/create_feed_repository.dart';

//Pending,Approve,Reject,Join
/* 
join- go to join screen
pending-go to alertdialoguebox that shows pending
reject-go to alertdialoguebox that shows reject
approve-go to alertdialogue box that shows approved and then go to create screen
 */
class KycDetailsUpdate extends ChangeNotifier {
  final createFeedRepository = CreateFeedRepository();
  final profileRepository = ProfileRepository();

  KycDetailsUpdate() {
    getRoleType();
  }

  TextEditingController addressController = TextEditingController();
  TextEditingController adarNoController = TextEditingController();
  TextEditingController displayNameController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> gendervalueNotifier = ValueNotifier(null);

  String? message;
  String? kycstatus ='Approved';
  String? roleType = '';

  Future<void> addallKycDetails(BuildContext context) async {
    final userId = await LocalStorage.getUserId();

    final result =
        await createFeedRepository.addKycDetails(KycUserDetailsEntity(
      address: addressController.text,
      adharNo: adarNoController.text,
      dateOfBirth: dateOfBirthController.text,
      displayName: displayNameController.text,
      id: userId,
      kycStatus: 'Pending',
      gender: gendervalueNotifier.value,
    ));
    if (result.status == 200) {
      print(result.message);
      message = result.message ?? "";
       sucessAlertPopUp(context,
      title: 'KYC updated Successfully',
      subtitle:  'We will verify your Aadhaar card and we will update you soon to active your journalist profile.',
        richtext1: 'Need help? Email: ',
        richText2: 'help@thebharatnews.in',
        backNavigtion: (){
       Navigator.pushNamed(context,RouteList.homeScreen);
        }
        );
       getProfileDetails(); 
    }
    notifyListeners();
  }

  Future<void> getProfileDetails() async {
  
    final userId = await LocalStorage.getUserId();
    final result =
        await profileRepository.getProfile(GetProfileEntity(id: userId));
    if (result.status == 200) {
      print(result.response?.kycStatus ?? "");
      kycstatus = result.response?.kycStatus ?? "";
      await LocalStorage.setRoleType(result.response?.roleType ?? '');
      if (result.response?.roleType == 'Reporter') {
        kycstatus = result.response?.roleType ?? '';
      }
      roleType = result.response?.roleType ?? "";
       print(result.response?.roleType ?? "");
      getRoleType();
    }
    notifyListeners();
  }

  Future<void> kycRoleTypeUpdate(BuildContext context) async {
    final id = await LocalStorage.getId();

    final result = await createFeedRepository
        .addRoleTypeDetails(KycRoleTypeEntity(id: id, roleType: 'Reporter'));
    if (result.status == 200) {
      getProfileDetails();
      Navigator.pushNamed(context, RouteList.homeScreen);
    }
    notifyListeners();
  }

  getRoleType() async {
    var roleType = await LocalStorage.getRoleType();
    roleType = roleType ?? '';
  }
}
