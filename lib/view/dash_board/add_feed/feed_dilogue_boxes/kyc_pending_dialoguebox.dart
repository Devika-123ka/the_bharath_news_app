import 'package:flutter/material.dart';
import '../../../../common/constants/image_constants.dart';
import '../../../../utils/sucess_alert_dialog.dart';

 kycPending(BuildContext context){
  return successAlertDialogBox(context,
   ImageConstants.kycpendinglogo,
    'Your KYC pending',
     "We will verify your Aadhaar card and \nwe will update you soon to active\n your journalist profile.",
      'Need help? Email:',
      'help@thebharatnews.in');
}

accountBlocked(BuildContext context){
  return successAlertDialogBox(context,
   ImageConstants.accountblockedlogo,
    'Your Account is Blocked',
     "Your account got blocked due to\n unwanted news posted in the\n application.",
      'Need help? Email:',
      'help@thebharatnews.in');
}

kycUpdated(BuildContext context){
  return successAlertDialogBox(context,
  
   ImageConstants.sucessfullimage,
    'KYC updated Successfully',
     "We will verify your Aadhaar card and\n we will update you soon to active\n your journalist profile.",
      'Need help? Email:',
      'help@thebharatnews.in');
}
kycSuccess(BuildContext context){
  return successAlertDialogBox(context,
   ImageConstants.kycSuccessful,
    'KYC Verified Successfully',
     "Your Aadhaar card verify, Now your\n journalist profile is active now you\n can start posting the NEWS and Poll.",
      'Need help? Email:',
      'help@thebharatnews.in');
}