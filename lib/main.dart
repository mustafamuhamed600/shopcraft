import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shopping_app/L10n/app_localizations.dart';
import 'package:shopping_app/core/routes/pages.dart';
import 'package:shopping_app/core/routes/routes_name.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Multi-Language Shop',
      debugShowCheckedModeBanner: false,

      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: const [Locale('en'), Locale('ar')],

      locale: const Locale('ar'),

      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Suwannaphum',
      ),

      initialRoute: RoutesName.welcome,
      onGenerateRoute: AppRoute.generate,
    );
  }
}
