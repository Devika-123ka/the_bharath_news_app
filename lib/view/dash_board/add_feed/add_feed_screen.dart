import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'all_notification/feed_creating_screen.dart';
import 'kyc_status.dart/kyc_blocked_screen.dart';
import 'kyc_status.dart/kyc_pending_screen.dart';
import 'kyc_status.dart/kyc_success_screen.dart';
import '../../../view_model/kyc_detail_update_viewmodel.dart';
import 'create_feed_login_screen.dart';

class AddFeedScreen extends StatelessWidget {
  const AddFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _kycDetailsVm = Provider.of<KycDetailsUpdate>(context);

    return _kycDetailsVm.roleType == 'Reporter'
        ? FeedCreatingScreen()
        : Scaffold(
            body: Center(
                child: loadScaffoldBodyBasedOnStatus(_kycDetailsVm, context)),
          );
  }

  loadScaffoldBodyBasedOnStatus(
      KycDetailsUpdate kycDetailsVm, BuildContext context) {
    // /Pending,Approve,Reject,Join
    switch (kycDetailsVm.kycstatus) {
      case "Join":
        return CreatingFeedScreen();
      case "Pending":
        return KycPendingScreen();
      case "Approved":
        return KycSuccessScreen();
      case "Rejected":
        return KycBlockedScreen();
      default:
        return Container();
    }
  }
}
