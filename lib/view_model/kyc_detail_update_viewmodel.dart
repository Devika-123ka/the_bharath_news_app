import 'package:flutter/material.dart';
import '../common/extenstions/string_extenstions.dart';
import '../common/constants/route_constant.dart';
import '../common/constants/string_constants.dart';
import '../data/local_storage.dart';
import '../models/Entity/kyc_details_update_entity.dart';
import '../models/Entity/kyc_role_type_entity.dart';
import '../repository/profile_repository.dart';
import '../models/Entity/get_profile_entity.dart';
import '../repository/create_feed_repository.dart';
import '../utils/sucess_alert_dialog.dart';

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

  TextEditingController addressController = TextEditingController();
  TextEditingController adarNoController = TextEditingController();
  TextEditingController displayNameController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> gendervalueNotifier = ValueNotifier(null);

  String? message;
  String? kycstatus;
  bool? isnotintrested;
  bool iskycscreen=true;
  Future<void> addallKycDetails(BuildContext context) async {
    final userId = await LocalStorage.getUserId();
    final result =
        await createFeedRepository.addKycDetails(KycUserDetailsEntity(
      address: isnotintrested == false ? addressController.text : '',
      adharNo: isnotintrested == false ? adarNoController.text : '',
      dateOfBirth: isnotintrested == false ? dateOfBirthController.text : '',
      displayName: isnotintrested == false ? displayNameController.text : '',
      id: userId,
      kycStatus: isnotintrested == false ? 'Pending' : 'Not interested',
      gender: isnotintrested == false ? gendervalueNotifier.value : '',
    ));
    if (result.status == 200) {
      print(result.message);
      message = result.message ?? "";
     isnotintrested==false? sucessAlertPopUp(context,
          title: StringConstants.kYCVerifiedSuccessfully.t(context),
          subtitle:
              StringConstants.weWillVerifyYourAadhaarCardAndWeWillUpdateYouSoonToActiveYourJournalistProfile.t(context),
          richtext1: StringConstants.needhelpEmail.t(context),
          richText2: StringConstants.loginScreenMail.t(context),
          isBackAction: true,
           backNavigtion: () {
        Navigator.pushNamed(context, RouteList.homeScreen);
      }): Navigator.pushNamed(context, RouteList.homeScreen);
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
      if (result.response?.roleType == 'Reporter') {
        if (result.response?.kycStatus == 'Rejected') {
          kycstatus = result.response?.kycStatus ?? '';
        } else {
          kycstatus = result.response?.roleType ?? '';
        }
      }
      print(result.response?.roleType ?? "");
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
}
