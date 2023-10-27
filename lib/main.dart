import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'common/constants/route_constant.dart';
import 'firebase_options.dart';
import 'news_app.dart';
import 'routes.dart';
import 'utils/app_localization.dart';
import 'view_model/auth_view_model.dart';
import 'view_model/create_feed_viewmodel.dart';
import 'view_model/create_polls_active_viewmodel.dart';
import 'view_model/created_news_active_view_model.dart';
import 'view_model/dash_board_viewmodel.dart';
import 'view_model/image_picker_viewmodel.dart';
import 'view_model/kyc_detail_update_viewmodel.dart';
import 'view_model/likes_view_model.dart';
import 'view_model/profile_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await FirebasePushNotifications().initNotifications();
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
        ChangeNotifierProvider(create: (context) => ImageSelector()),
        ChangeNotifierProvider(create: (context) => ImageprofileSelector()),
        ChangeNotifierProvider(create: (context) => ImagedpSelector()),
        ChangeNotifierProvider(create: (context) => LikesViewModel()),
        ChangeNotifierProvider(create: (context) => ProfileViewModel()),
        ChangeNotifierProvider(create: (context) => KycDetailsUpdate()),
        ChangeNotifierProvider(create: (context)=>CreatedNewsActiveViewModel()),
        ChangeNotifierProvider(create: (context)=>CreatedPollsActiveViewModel()),
      ],
      child: MaterialApp(
        title: "The Bharat News App",
        debugShowCheckedModeBanner: false,
        supportedLocales: [
          const Locale('en', 'US'),
          const Locale('te', 'IN'),
        ],
        localizationsDelegates: const [
          AppLocalizations.delegate,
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
