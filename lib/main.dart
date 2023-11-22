import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view_model/terms_viewmodel.dart';
import 'view_model/report_view_model.dart';
import 'common/constants/route_constant.dart';
import 'firebase_options.dart';
import 'news_app.dart';
import 'routes.dart';
import 'utils/app_localization.dart';
import 'view_model/auth_view_model.dart';
import 'view_model/create_feed_viewmodel.dart';
import 'view_model/all_feeds_viewmodel.dart';
import 'view_model/dash_board_viewmodel.dart';
import 'view_model/kyc_detail_update_viewmodel.dart';
import 'view_model/likes_view_model.dart';
import 'view_model/notification_viewmodel.dart';
import 'view_model/profile_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebasePushNotifications().initNotifications();
   FlutterError.onError = (errorDetails) {
   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
   
    };
    PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
    final PendingDynamicLinkData? data = await FirebaseDynamicLinks.instance.getInitialLink();
      final Uri? deepLink = data?.link;

   if (deepLink != null) {
  // Extract parameters (title, description, image URL) from the deepLink and use them as needed in your app.
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => DashBoardViewModel()),
        ChangeNotifierProvider(create: (context) => CreateFeedViewModel()),
        ChangeNotifierProvider(create: (context) => AuthViewModel()),
        ChangeNotifierProvider(create: (context) => LikesViewModel()),
        ChangeNotifierProvider(create: (context) => ProfileViewModel()),
        ChangeNotifierProvider(create: (context) => KycDetailsUpdate()),
        ChangeNotifierProvider(create: (context) => AllFeedsViewModel()),
        ChangeNotifierProvider(create: (context) => NotificationViewModel()),
        ChangeNotifierProvider(create: (context) => ReportViewModel()),
         ChangeNotifierProvider(create: (context) => TermsViewModel()),
      ],
      child: MaterialApp(
        title: "The Bharat",
        debugShowCheckedModeBanner: false,
        supportedLocales: [
          const Locale('en', 'US'),
          const Locale('te', 'IN'),
        ],
        localizationsDelegates: const [
          AppLocalizations.delegate,
    //       GlobalMaterialLocalizations.delegate,
    // GlobalWidgetsLocalizations.delegate,
    // GlobalCupertinoLocalizations.delegate,
        ],
        theme: ThemeData(
          useMaterial3: true,
        ),
        initialRoute: RouteList.initial,
        routes: Routes.routes,
      ),
    );
  }
}
