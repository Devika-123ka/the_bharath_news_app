import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/models/response/profile_res.dart';
import 'package:the_bharat_news_app/view_model/dropdown_view_model.dart';
import 'package:the_bharat_news_app/view_model/image_picker_viewmodel.dart';

import 'common/constants/route_constant.dart';
import 'routes.dart';
import 'utils/app_localization.dart';
import 'view_model/auth_view_model.dart';
import 'view_model/create_feed_viewmodel.dart';
import 'view_model/dash_board_viewmodel.dart';
import 'view_model/profile_view_model.dart';

void main() {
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
        ChangeNotifierProvider(create: (context) => DropDownViewModel()),
        ChangeNotifierProvider(create: (context) => ImageSelector()),
        ChangeNotifierProvider(create: (context) => ImageprofileSelector()),
        ChangeNotifierProvider(create: (context) => ImagedpSelector()),
        ChangeNotifierProvider(create: (context)=>ProfileViewModel()),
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
