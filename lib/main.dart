import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/CommentsController.dart';
import 'package:wahaj/Controller/CoursesController.dart';
import 'package:wahaj/Controller/ExamsController.dart';
import 'package:wahaj/Controller/FavoriteController.dart';
import 'package:wahaj/Controller/GovernoratesController.dart';
import 'package:wahaj/Controller/IBCategoriyController.dart';
import 'package:wahaj/Controller/IBCategoryQuestions.dart';
import 'package:wahaj/Controller/IBStoryController.dart';
import 'package:wahaj/Controller/LocaleProvider.dart';
import 'package:wahaj/Controller/MinisterialQuestionsController.dart';
import 'package:wahaj/Controller/NotificationsController.dart';
import 'package:wahaj/Controller/OAPSController.dart';
import 'package:wahaj/Controller/ProfileController.dart';
import 'package:wahaj/Controller/ReviewsController.dart';
import 'package:wahaj/Controller/SchoolsController.dart';
import 'package:wahaj/Controller/SettingController.dart';
import 'package:wahaj/Controller/StagesController.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Controller/StudentVideoExamController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/StudySchedules,.dart';
import 'package:wahaj/Controller/SubjectController.dart';
import 'package:wahaj/Controller/SubscriptionsController.dart';
import 'package:wahaj/Controller/ThemeProvider.dart';
import 'package:wahaj/Controller/TimerProvider.dart';
import 'package:wahaj/Controller/UserSessionController.dart';
import 'package:wahaj/Controller/UsersController.dart';
import 'package:wahaj/Controller/VideoController.dart';
import 'package:wahaj/Services/Localization/service.dart';
import 'package:wahaj/Theme/dark.dart';
import 'package:wahaj/Theme/light.dart';
import 'package:wahaj/View/splashScreen.dart';
import 'package:wahaj/firebase_options.dart';
import 'package:wahaj/routes/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );
  await FlutterDownloader.initialize(debug: true, ignoreSsl: true);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeRight,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown
  ]);

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (_) => TimerProvider(),
      lazy: true,
    ),
    ChangeNotifierProvider(
      create: (_) => LocaleProvider(),
      lazy: true,
    ),
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      lazy: true,
    ),
  ], child: const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<LocaleProvider>(context, listen: true);
    var theme = Provider.of<ThemeProvider>(context, listen: true);
    return ShowCaseWidget(
      builder: Builder(
          builder: (context) => GetMaterialApp(
                debugShowCheckedModeBanner: false,
                translationsKeys: AppTranslation.translationsKeys,
                locale: provider.locale,
                fallbackLocale: const Locale('en', 'US'),
                onGenerateRoute: AppRoutes.generateRoute,
                initialBinding: BindingsBuilder(() {
                  Get.lazyPut(() => AuthorizationController());
                  Get.lazyPut(() => SchoolsController());
                  Get.lazyPut(() => StudentsController());
                  Get.lazyPut(() => SettingController());
                  Get.lazyPut(() => StagesController());
                  Get.lazyPut(() => CoursesController());
                  Get.lazyPut(() => UsersController());
                  Get.lazyPut(() => SubjectController());
                  Get.lazyPut(() => OAPSController());
                  Get.lazyPut(() => StudentExamController());
                  Get.lazyPut(() => UserSessionController());
                  Get.lazyPut(() => ExamsController());
                  Get.lazyPut(() => IBCategoryController());
                  Get.lazyPut(() => IBQuestionsController());
                  Get.lazyPut(() => IBStoryController());
                  Get.lazyPut(() => NotificationsController());
                  Get.lazyPut(() => FavoriteController());
                  Get.lazyPut(() => SubscriptionsController());
                  Get.lazyPut(() => StudySchedulesController());
                  Get.lazyPut(() => MinisterialQuestionsController());
                  Get.lazyPut(() => StudentVideoExamController());
                  Get.lazyPut(() => ReviewsController());
                  Get.lazyPut(() => VideoController());
                  Get.put(GovernoratesController());
                  Get.lazyPut(() => ProfileController());
                  Get.lazyPut(() => CommentsController());
                }),
                themeMode: theme.isDarkMode ? ThemeMode.dark : ThemeMode.light,
                theme: lightTheme,
                darkTheme: darkTheme,
                home: const SplashScreen(),
              )),
    );
  }
}
