import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/common/constants/route_constant.dart';

import 'data/language.dart';
import 'routes.dart';
import 'utils/app_localization.dart';
import 'view_model/dash_board_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => DashBoardViewModel())
      ],
      child: MaterialApp(
        title: "The Bharat News App",
        debugShowCheckedModeBanner: false,
        supportedLocales:
            Languages.languages.map((e) => Locale(e.code)).toList(),
        locale: const Locale('en','te'),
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
