import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Provider/AuthorizationProvider.dart';
import 'package:wahaj/Services/Localization/service.dart';
import 'package:wahaj/Theme/dark.dart';
import 'package:wahaj/Theme/light.dart';
import 'package:wahaj/View/splashScreen.dart';
import 'package:wahaj/routes/routes.dart';
import 'Provider/LocaleProvider.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthorizationProvider()),
        ],
        child: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
            },
          child: Consumer<LocaleProvider>(builder: (_, provider, __) {
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              translationsKeys: AppTranslation.translationsKeys,
              locale: provider.locale,
              fallbackLocale: const Locale('en', 'US'),
              onGenerateRoute: AppRoutes.generateRoute,
              themeMode: ThemeMode.system,
              theme: lightTheme,
              darkTheme: darkTheme,
              home: const SplashScreen(),
            );
          }),
    ));
  }
}
