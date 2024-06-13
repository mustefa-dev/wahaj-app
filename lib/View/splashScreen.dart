import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Controller/UserSessionController.dart';
import 'package:wahaj/View/widget/custom/logoBox.dart';

class SplashScreen extends StatefulWidget {
  static const String id = "/SplashScreen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final StudentsController studentsController = Get.find();

  final UserSessionController userSessionController = Get.find();

  late Animation _animation;

  getStudentInformation() async => await studentsController.fullDetails();

  computeTheNextRoute() async {
    if (!_controller.isCompleted) return;

    final AuthorizationController authorizationController = Get.find();
    await authorizationController.initialPreferencesValue();
    await Future.delayed(const Duration(milliseconds: 2000));

    if(!mounted) return;
    if(authorizationController.logged) {
      await getStudentInformation().then((value) {
        Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil("/layout", (r)=> false);
      }).catchError((error) {
        authorizationController.logout();
        Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil("/slider", (r)=> false);
      });
    } else {
      Navigator.of(context, rootNavigator: true).pushNamedAndRemoveUntil("/slider", (r)=> false);
    }
  }

  @override
  void initState() {
    userSessionController.create();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000));
    _animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(_controller);
    _controller.forward();
    _controller.addListener(() {
      setState(() {});
      computeTheNextRoute();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(top: -81.35, right: 0, left: 0, child: SvgPicture.asset('assets/svg/vector-1.svg' ,width: 646.913, height: 646.913,)),

          Positioned(
            right: 0,
            left: 0,
            child: AnimatedOpacity(
              opacity: _animation.isCompleted ? 1 : 0,
              duration: const Duration(milliseconds: 1000),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Column(
                  children: [
                    const LogoSizedBox(),
                    Text("learnForBetterFuture".tr,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        fontSize: 32
                    ),),
                  ],
                ),
              ),
            ),
          ),

          Positioned(bottom: -100.65, right: 0, left: 0, child: SvgPicture.asset('assets/svg/vector-2.svg', width: 648.914, height: 504.668,)),
        ],
      ),
    );
  }
}
