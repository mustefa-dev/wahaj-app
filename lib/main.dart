import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Theme/dark.dart';
import 'package:wahaj/Theme/light.dart';
import 'package:wahaj/View/splashScreen.dart';
import 'package:wahaj/routes/routes.dart';
import 'Provider/LocaleProvider.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => LocaleProvider(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LocaleProvider>(context, listen: true);
    var locale = provider.locale;
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: locale,
        onGenerateRoute: AppRoutes.generateRoute,
        themeMode: ThemeMode.system,
        theme: lightTheme,
        darkTheme: darkTheme,
        home: const SplashScreen());
  }
}
