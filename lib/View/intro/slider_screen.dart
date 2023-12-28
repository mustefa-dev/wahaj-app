import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/account/signup/signup_screen.dart';
import 'package:wahaj/View/widget/button/primary_button.dart';
import 'package:wahaj/View/widget/button/secondary_button.dart';
import 'package:wahaj/View/widget/custom/logo_box.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class SliderScreen extends StatelessWidget {
  static const String id = "/SliderScreen";
  const SliderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 500,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  top: 0,
                  right: 0,
                  left: 0,
                  child: Container(
                    height: 450,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: [
                            Theme.of(context).primaryColor,
                            Theme.of(context).primaryColorLight
                          ],
                        ),
                        borderRadius: const BorderRadius.vertical(
                            bottom: Radius.elliptical(200, 80))),
                    child: Stack(
                      children: [
                        const Positioned(
                            top: 34,
                            right: 0,
                            left: 0,
                            child:
                                Opacity(opacity: 0.6, child: LogoSizedBox())),
                        Positioned(
                            child: SvgPicture.asset("assets/svg/intro.svg")),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 388,
                  right: 0,
                  left: 0,
                  child: Container(
                    width: 104,
                    height: 104,
                    padding: primaryPadding,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).cardColor,
                        boxShadow: [
                          BoxShadow(
                              color: Theme.of(context).shadowColor,
                              blurRadius: 15.0,
                              offset: const Offset(0.0, 0.75))
                        ]),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).primaryColor,
                      ),
                      child: SvgPicture.asset("assets/svg/logo.svg"),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 32,
          ),
          Padding(
            padding: primaryPadding,
            child: Column(
              children: [
                Text(
                  AppLocalizations.of(context)!.discoverCreateExcellence,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 16,),
                SizedBox(
                  width: 232,
                  child: Text(
                    AppLocalizations.of(context)!.wahajDescription,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(height: 80,),
                PrimaryButton(title: AppLocalizations.of(context)!.login, onTapFun: () {
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => const SignupScreen()));
                },),
                const SizedBox(height: 16,),
                SecondaryButton(title: AppLocalizations.of(context)!.signup, onTapFun: () {
                  Navigator.push(context, MaterialPageRoute(builder: (builder) => const SignupScreen()));
                },),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
