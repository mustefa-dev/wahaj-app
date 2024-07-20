import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pin_code_text_field/pin_code_text_field.dart';
import 'package:provider/provider.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Controller/TimerProvider.dart';
import 'package:wahaj/View/account/widget/accountContainer.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/Models/enum.dart';

class VerifyOTPCode extends StatefulWidget {
  const VerifyOTPCode({super.key});

  @override
  State<VerifyOTPCode> createState() => _VerifyOTPCodeState();
}

class _VerifyOTPCodeState extends State<VerifyOTPCode> {
  final AuthorizationController authorizationController = Get.find();
  GlobalKey<FormState> formKey = GlobalKey();
  bool loading = false;
  String? message;
  String hint = "otpCodeHadSendWhatsapp";

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TimerProvider>(context, listen: false).startTimer();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final arguments = (ModalRoute.of(context)?.settings.arguments ??
        <String, dynamic>{}) as Map;
    final OTPVerificationStatus status = arguments['status'];
    return AccountContainer(
      title: "verifyMobileNumber".tr,
      description: status == OTPVerificationStatus.signup
          ? "verifyMobileNumberSignupDescription".tr
          : "verifyMobileNumberForgetPasswordDescription".tr,
      iconPath: "assets/svg/verify.svg",
      body: Form(
        key: formKey,
        child: Consumer<TimerProvider>(
          builder: (ctx, provider, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "${provider.minutes} : ${(provider.seconds % 60)}",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Align(
                    alignment: Alignment.center,
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: PinCodeTextField(
                        controller: authorizationController.otp,
                        autofocus: false,
                        isCupertino: false,
                        maxLength: 6,
                        pinBoxRadius: size.width > 415 ? 20 : 14,
                        pinBoxBorderWidth: 1,
                        pinBoxWidth: size.width > 415 ? 52 : 42,
                        pinBoxHeight: size.width > 415 ? 52 : 42,
                        pinBoxColor: Colors.transparent,
                        highlightColor: Theme.of(context).primaryColor,
                        defaultBorderColor: Theme.of(context).colorScheme.outline,
                        hasTextBorderColor: Theme.of(context).colorScheme.outline,
                        errorBorderColor: Theme.of(context).colorScheme.error,
                        highlightAnimationBeginColor:
                        Theme.of(context).primaryColor,
                        highlightAnimationEndColor:
                        Theme.of(context).secondaryHeaderColor,
                        pinTextStyle: Theme.of(context).textTheme.displayMedium,
                        onTextChanged: (text) {},
                        wrapAlignment: WrapAlignment.center,
                        pinBoxDecoration:
                        ProvidedPinBoxDecoration.defaultPinBoxDecoration,
                        highlightAnimation: true,
                        pinTextAnimatedSwitcherTransition:
                        ProvidedPinBoxTextAnimation.scalingTransition,
                        pinTextAnimatedSwitcherDuration:
                        const Duration(milliseconds: 300),
                      ),
                    ),
                  ),
                ),
                Text.rich(
                  textAlign: TextAlign.center,
                  TextSpan(
                    children: [
                      TextSpan(
                          text: "${hint.tr} ",
                          style: Theme.of(context).textTheme.bodySmall),
                      TextSpan(
                          text: authorizationController.mobile,
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                if(provider.ifTimerComplete()) ...[
                  const SizedBox(height: 30,),
                  Text(
                    "resendOtpCode".tr,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          setState(() {
                            message = null;
                            loading = true;
                            hint = "otpCodeHadSendSMS";
                          });
                          Future? resend;

                          if(status == OTPVerificationStatus.resetPassword) {
                            resend = authorizationController.requestSMSPasswordReset();

                          } else if(status == OTPVerificationStatus.signup) {
                            resend = authorizationController.send_sms_otp();
                          }
                          await resend!.then((value) {
                            Provider.of<TimerProvider>(context, listen: false).startTimer();
                          }).catchError((error) {
                            setState(() {
                              message = error;
                            });
                          }).whenComplete(() {
                            setState(() {
                              loading = false;
                            });
                          });
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(width: 1, color: Colors.grey.shade300)
                              ),
                              child: SvgPicture.asset("assets/svg/chat.svg", width: 25, color: Theme.of(context).primaryColor,),
                            ),
                            Text("sms".tr, style: Theme.of(context).textTheme.headlineSmall,)
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () async {
                          setState(() {
                            message = null;
                            loading = true;
                            hint = "otpCodeHadSendWhatsapp";
                          });
                          Future? resend;

                          if(status == OTPVerificationStatus.resetPassword) {
                            resend = authorizationController.requestWhatsappPasswordReset();

                          } else if(status == OTPVerificationStatus.signup) {
                            resend = authorizationController.send_whatsapp_otp();
                          }
                          await resend!.then((value) {
                            Provider.of<TimerProvider>(context, listen: false).startTimer();
                          }).catchError((error) {
                            setState(() {
                              message = error;
                            });
                          }).whenComplete(() {
                            setState(() {
                              loading = false;
                            });
                          });
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(width: 1, color: Colors.grey.shade300)
                              ),
                              child: SvgPicture.asset("assets/svg/whatsapp2.svg", width: 25, color: Theme.of(context).primaryColor,),
                            ),
                            Text("whatsapp".tr, style: Theme.of(context).textTheme.headlineSmall,)
                          ],
                        ),
                      )
                    ],
                  )
                ]
              ],
            );
          },
        ),
      ),
      bottomWidget: Column(
        children: [
          if (message != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                message!.tr,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          loading
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : PrimaryButton(
                  title: "verifyOtpCode".tr,
                  onTapFun: () async {
                    if (formKey.currentState!.validate()) {
                      setState(() {
                        loading = true;
                        message = null;
                      });
                      if (status == OTPVerificationStatus.resetPassword) {
                        await authorizationController
                            .passwordResetPre()
                            .then((value) {
                          Navigator.of(context, rootNavigator: true)
                              .pushNamed("/setupNewPassword");
                        }).catchError((error) {
                          setState(() {
                            message = error;
                          });
                        }).whenComplete(() {
                          setState(() {
                            loading = false;
                          });
                        });
                      } else if (status == OTPVerificationStatus.signup) {
                        await authorizationController
                            .pre_register()
                            .then((value) {
                          Navigator.of(context, rootNavigator: true)
                              .pushNamed("/signupStepper");
                        }).catchError((error) {
                          setState(() {
                            message = error;
                          });
                        }).whenComplete(() {
                          setState(() {
                            loading = false;
                          });
                        });
                      }
                    }
                  }),
          const SizedBox(
            height: 16,
          ),
          if (status == OTPVerificationStatus.update)
            SecondaryButton(
                title: "backToSignUp".tr,
                onTapFun: () {
                  Navigator.pop(context);
                }),
        ],
      ),
    );
  }
}
