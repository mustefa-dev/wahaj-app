import 'package:flutter/material.dart';
import 'package:wahaj/View/account/completeSignUpStepper.dart';
import 'package:wahaj/View/account/loginScreen.dart';
import 'package:wahaj/View/account/requestReset.dart';
import 'package:wahaj/View/account/setupNewPassword.dart';
import 'package:wahaj/View/account/signupScreen.dart';
import 'package:wahaj/View/account/verifyOTP.dart';
import 'package:wahaj/View/bag/subscription.dart';
import 'package:wahaj/View/exams/pages/notes.dart';
import 'package:wahaj/View/exams/pages/history.dart';
import 'package:wahaj/View/exams/pages/questions.dart';
import 'package:wahaj/View/exams/pages/result.dart';
import 'package:wahaj/View/favorite/favoriteCourses.dart';
import 'package:wahaj/View/home/home.dart';
import 'package:wahaj/View/information/Pages/InformationBank/chooseChallenge.dart';
import 'package:wahaj/View/information/Pages/result.dart';
import 'package:wahaj/View/intro/sliderScreen.dart';
import 'package:wahaj/View/layout/layoutScreen.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/ministries/ministries.dart';
import 'package:wahaj/View/notification/notifications.dart';
import 'package:wahaj/View/payment/card.dart';
import 'package:wahaj/View/payment/methods.dart';
import 'package:wahaj/View/payment/qr_code.dart';
import 'package:wahaj/View/plans/studyPlan.dart';
import 'package:wahaj/View/profile/pages/account/information.dart';
import 'package:wahaj/View/profile/pages/delete/confirm.dart';
import 'package:wahaj/View/profile/pages/delete/deleteAccount.dart';
import 'package:wahaj/View/profile/pages/setting/language.dart';
import 'package:wahaj/View/profile/pages/setting/safety.dart';
import 'package:wahaj/View/profile/pages/setting/updatePassword.dart';
import 'package:wahaj/View/profile/pages/setting/video.dart';
import 'package:wahaj/View/profile/pages/support/licences.dart';
import 'package:wahaj/View/profile/pages/support/supportCenter.dart';
import 'package:wahaj/View/profile/pages/support/whoWeAre.dart';
import 'package:wahaj/View/ranking/ranking.dart';
import 'package:wahaj/View/reviews/reviewCourses.dart';
import 'package:wahaj/View/reviews/reviews.dart';
import 'package:wahaj/View/splashScreen.dart';
import 'package:wahaj/View/subscription/subscriptions.dart';
import 'package:wahaj/View/teacher/teacherProfile.dart';
import 'package:wahaj/View/teacher/teachers.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomePage());
      case '/splash':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/slider':
        return MaterialPageRoute(builder: (_) => const SliderScreen());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case '/verifyOTP':
        return MaterialPageRoute(builder: (_) => const VerifyOTPCode(), settings: settings);
      case '/signupStepper':
        return MaterialPageRoute(builder: (_) => const CompleteSignUpStepper());
      case '/forgetPassword':
        return MaterialPageRoute(builder: (_) => const RequestResetPassword());
      case '/setupNewPassword':
        return MaterialPageRoute(builder: (_) => const SetupNewPassword());
      case '/layout':
        return MaterialPageRoute(builder: (_) => const LayoutScreen());
      case '/teacher':
        return MaterialPageRoute(builder: (_) => const TeacherProfile(item: null,), settings: settings);
      case '/lecture':
        return MaterialPageRoute(builder: (_) => const LecturerPage());
      case '/personalInformation':
        return MaterialPageRoute(builder: (_) => const PersonalInformationPage());
      case '/language':
        return MaterialPageRoute(builder: (_) => const LanguagePage());
      case '/video':
        return MaterialPageRoute(builder: (_) => const VideoPage());
      case '/safety':
        return MaterialPageRoute(builder: (_) => const SafetyPage());
      case '/updatePassword':
        return MaterialPageRoute(builder: (_) => const UpdatePasswordPage());
      case '/subjectExamResult':
        return MaterialPageRoute(builder: (_) => const SubjectExamResult());
      case '/examNotes':
        return MaterialPageRoute(builder: (_) => const ExamNotes());
      case '/examQuestions':
        return MaterialPageRoute(builder: (_) => const ExamQuestions());
      case '/examResult':
        return MaterialPageRoute(builder: (_) => const ExamResult());
      case '/paymentMethods':
        return MaterialPageRoute(builder: (_) => const PaymentMethods());
      case '/QRCodeMethod':
        return MaterialPageRoute(builder: (_) => const QRCodeMethod());
      case '/creditCardPayment':
        return MaterialPageRoute(builder: (_) => const CreditCardPayment());
      case '/supportCenter':
        return MaterialPageRoute(builder: (_) => const SupportCenter());
      case '/whoWeAre':
        return MaterialPageRoute(builder: (_) => const WhoWeAre());
      case '/license':
        return MaterialPageRoute(builder: (_) => const WahajLicences());
      case '/subscriptions':
        return MaterialPageRoute(builder: (_) => const SubscriptionPage());
      case '/chooseChallenge':
        return MaterialPageRoute(builder: (_) => const ChooseYourChallenge(), settings: settings);
      case '/challengeResult':
        return MaterialPageRoute(builder: (_) => const ChallengeResult());
      case '/deleteAccount':
        return MaterialPageRoute(builder: (_) => const DeleteAccount());
      case '/notificationScreen':
        return MaterialPageRoute(builder: (_) => const NotificationScreen());
      case '/bagSubscriptions':
        return MaterialPageRoute(builder: (_) => const BagSubscriptions());
      case '/favoriteCourses':
        return MaterialPageRoute(builder: (_) => const FavoriteCourses());
      case '/confirmAccountDeletion':
        return MaterialPageRoute(builder: (_) => const ConfirmAccountDeletion());
      case '/ministriesScreen':
        return MaterialPageRoute(builder: (_) => const MinistriesScreen());
      case '/studyPlanScreen':
        return MaterialPageRoute(builder: (_) => const StudyPlanScreen());
      case '/ourTeachersScreen':
        return MaterialPageRoute(builder: (_) => const OurTeachersScreen());
      case '/studentsRanking':
        return MaterialPageRoute(builder: (_) => const StudentsRanking());
      case '/reviewsCoursesScreen':
        return MaterialPageRoute(builder: (_) => const ReviewsCoursesScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Error'),
        ),
        body: const Center(
          child: Text('ERROR'),
        ),
      );
    });
  }
}
