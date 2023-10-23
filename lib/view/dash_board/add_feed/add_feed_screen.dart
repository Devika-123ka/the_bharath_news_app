import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/feed_dilogue_boxes/kyc_pending_dialoguebox.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/kyc_status.dart/kyc_blocked_screen.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/kyc_status.dart/kyc_pending_screen.dart';
import 'package:the_bharat_news_app/view/dash_board/add_feed/kyc_status.dart/kyc_success_screen.dart';
import 'package:the_bharat_news_app/view_model/kyc_detail_update_viewmodel.dart';
import '../../../view_model/dash_board_viewmodel.dart';
import 'create_feed_login_screen.dart';

class AddFeedScreen extends StatelessWidget {
  const AddFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _kycDetailsVm = Provider.of<KycDetailsUpdate>(context);

    return Scaffold(
      body:
          Center(child: loadScaffoldBodyBasedOnStatus(_kycDetailsVm, context)),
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
      case "Approve":
        return KycSuccessScreen();
      case "Reject":
        return KycBlockedScreen();
      default:
    }
  }
}
