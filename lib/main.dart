import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/firebase_options.dart';
import 'package:the_bharat_news_app/news_app.dart';
import 'package:the_bharat_news_app/view_model/dropdown_view_model.dart';
import 'package:the_bharat_news_app/view_model/image_picker_viewmodel.dart';
import 'common/constants/route_constant.dart';
import 'view_model/create_feed_viewmodel.dart';
import 'view_model/auth_view_model.dart';
import 'routes.dart';
import 'utils/app_localization.dart';
import 'view_model/dash_board_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
   FirebaseApp app =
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
          ChangeNotifierProvider(create: (context) => DropDownViewModel()),
          ChangeNotifierProvider(create: (context) => ImageSelector()),
          ChangeNotifierProvider(create: (context) => ImageprofileSelector()),
            ChangeNotifierProvider(create: (context) => ImagedpSelector()),

      ],
      child: MaterialApp(
        title: "The Bharat News App",
        debugShowCheckedModeBanner: false,
        supportedLocales:[
          const Locale('en','US'),
         const Locale('te','IN'),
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
