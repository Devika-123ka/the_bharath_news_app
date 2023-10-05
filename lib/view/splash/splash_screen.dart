import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/route_constant.dart';
import 'package:the_bharat_news_app/common/constants/string_constants.dart';
import 'package:the_bharat_news_app/common/extenstions/string_extenstions.dart';
import 'package:the_bharat_news_app/core/api_mixin.dart';
import '../../common/constants/text_styles.dart';
import '../../view_model/sample_viewmodel.dart';

class SplashScreen extends StatelessWidget with BaseContextHelpers {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<SampleViewModel>(context);
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'The Bharat News App',
              style: TextStyles.body1(color: Colors.red),
            ),
            addVertical(50),
            TextButton(
                onPressed: () {
                  viewModel.userDetail(context);
                  context.go(RouteList.onboardingScreen);
                },
                child: Text(
                  StringConstants.Continue.t(context),
                  style: TextStyles.body2(),
                ))
          ],
        ),
      ),
    );
  }
}
