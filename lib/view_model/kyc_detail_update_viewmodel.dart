import 'package:flutter/material.dart';
import 'create_feed_viewmodel.dart';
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
import 'profile_view_model.dart';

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
  final createfeedviewmodel = CreateFeedViewModel();
  final profilrviewmodel = ProfileViewModel();
  TextEditingController addressController = TextEditingController();
  TextEditingController adarNoController = TextEditingController();
  TextEditingController displayNameController = TextEditingController();
  TextEditingController dateOfBirthController = TextEditingController();
  ValueNotifier<String?> gendervalueNotifier = ValueNotifier(null);

  String? message;
  String? kycstatus;
  bool isnotintrested = true;
  bool iskycscreen = true;
  bool isnewsChangepreference = false;
  void togglenotinterested() {
    isnotintrested = !isnotintrested;
    notifyListeners();
  }

  Future<void> addallKycDetails(BuildContext context) async {
    final userId = await LocalStorageClass.getUserId();
    final result =
        await createFeedRepository.addKycDetails(KycUserDetailsEntity(
      address: isnotintrested == true ? addressController.text : '',
      adharNo: isnotintrested == true ? adarNoController.text : '',
      dateOfBirth: isnotintrested == true ? dateOfBirthController.text : '',
      displayName: isnotintrested == true ? displayNameController.text : '',
      id: userId,
      kycStatus: isnotintrested == true ? 'Pending' : 'Not interested',
      gender: isnotintrested == true ? gendervalueNotifier.value : '',
    ));
    if (result.status == 200) {
      print(result.message);
      message = result.message ?? "";
      isnotintrested == true
          ? sucessAlertPopUp(context,
              title: StringConstants.kYCVerifiedSuccessfully.t(context),
              subtitle: StringConstants
                  .weWillVerifyYourAadhaarCardAndWeWillUpdateYouSoonToActiveYourJournalistProfile
                  .t(context),
              richtext1: StringConstants.needhelpEmail.t(context),
              richText2: StringConstants.loginScreenMail.t(context),
              isBackAction: true, backNavigtion: () {
              profilrviewmodel.kyc = 'Pending';
              Navigator.pushNamed(context, RouteList.homeScreen);

              getProfileDetails();
            })
          : Navigator.pushNamed(context, RouteList.homeScreen);
      isnewsChangepreference = true;
      createfeedviewmodel.getAllPreferencesdata();
      getProfileDetails();
    }
    notifyListeners();
  }

  Future<void> getProfileDetails() async {
    final userId = await LocalStorageClass.getUserId();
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
    final id = await LocalStorageClass.getUserId();

    final result = await createFeedRepository
        .addRoleTypeDetails(KycRoleTypeEntity(id: id, roleType: 'Reporter'));
    if (result.status == 200) {
      getProfileDetails();
      Navigator.pushNamed(context, RouteList.homeScreen);
    }
    notifyListeners();
  }
}
