import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/View/intro/sliderScreen.dart';
import 'package:wahaj/View/widget/custom/logoBox.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class SplashScreen extends StatefulWidget {
  static const String id = "/SplashScreen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation _animation;

  computeTheNextRoute() async {
    if (!_controller.isCompleted) return;

    // TODO: If the user is not authorized -> route to login/signup page
    // TODO: If the user is not activated -> route to verification page
    await Future.delayed(const Duration(milliseconds: 2000));

    if(!mounted) return;
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (builder) => const SliderScreen()),
            (route) => false);
  }

  @override
  void initState() {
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
              child: Column(
                children: [
                  const LogoSizedBox(),
                  Text(AppLocalizations.of(context)!.learnForBetterFuture, style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      fontSize: 32
                  ),)
                ],
              )
              )
          ),

          Positioned(bottom: -100.65, right: 0, left: 0, child: SvgPicture.asset('assets/svg/vector-2.svg', width: 648.914, height: 504.668,)),

        ],
      ),
    );
  }
}
