import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import '../../select_perfernces/select_news_preference.dart';
import 'all_feed/feed_creating_screen.dart';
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
    final dashBoardViewModel = Provider.of<DashBoardViewModel>(context);

    return WillPopScope(
      onWillPop: () => dashBoardViewModel.screensBackAction(),
      child: Scaffold(
        body:
            Center(child: loadScaffoldBodyBasedOnStatus(_kycDetailsVm, context)),
      ),
    );
  }

  loadScaffoldBodyBasedOnStatus(
      KycDetailsUpdate kycDetailsVm, BuildContext context) {
    switch (kycDetailsVm.kycstatus) {
       case "Not interested":
        return SelectNewsPreference();
      case "Join":
        return CreatingFeedScreen();
      case "Pending":
        return KycPendingScreen();
      case "Approved":
        return KycSuccessScreen();
      case "Rejected":
        return KycBlockedScreen();
      case "Reporter":
        return FeedCreatingScreen();
      default:
        return Container();
    }
  }
}
