import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:wahaj/View/payment/widget/question.dart';
import 'package:wahaj/View/profile/pages/widget/appbar.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/View/widget/form/checkboxField.dart';
import 'package:wahaj/View/widget/form/textField.dart';

class CreditCardPayment extends StatefulWidget {
  const CreditCardPayment({super.key});

  @override
  State<CreditCardPayment> createState() => _CreditCardPaymentState();
}

class _CreditCardPaymentState extends State<CreditCardPayment> {
  TextEditingController controller = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  final GlobalKey _one = GlobalKey();
  final GlobalKey _two = GlobalKey();
  final GlobalKey _three = GlobalKey();
  bool approve = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => ShowCaseWidget.of(context).startShowCase([_one, _two, _three]));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(140), // Set this height
          child: SettingProfileAppBar(
            title: "method3",
          )),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        child: Form(
          key: _key,
          child: Column(
            // crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    CustomTextField(
                      controller: controller,
                      hint: '---- ---- ---- ----',
                      label: 'cardNumber',
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade100),
                        child: SvgPicture.asset("assets/svg/qi_card.svg"),
                      ),
                    ),
                    CustomTextField(
                      controller: controller,
                      hint: 'cardHolderDesc',
                      label: 'cardHolder',
                      suffix: Showcase.withWidget(
                        key: _one,
                        width: size.width * 0.65,
                        height: 350,
                        targetShapeBorder: const CircleBorder(),
                        container: Container(
                          width: size.width * 0.65,
                          height: 350,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/images/holder_name.png",
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: Text(
                                  "showCase2Des".tr,
                                  maxLines: 2,
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                              SizedBox(
                                  height: 48,
                                  child: SecondaryButton(
                                      title: "done", onTapFun: () {}))
                            ],
                          ),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: QuestionContainer(),
                        ),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: size.width * 0.45,
                          child: CustomTextField(
                            controller: controller,
                            hint: 'month/day',
                            label: 'expDate',
                            suffix: Showcase.withWidget(
                              key: _two,
                              width: size.width * 0.65,
                              height: 350,
                              targetShapeBorder: const CircleBorder(),
                              container: Container(
                                width: size.width * 0.65,
                                height: 350,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/images/exp.png",
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: Text(
                                        "showCase3Des".tr,
                                        maxLines: 2,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    ),
                                    SizedBox(
                                        height: 48,
                                        child: SecondaryButton(
                                            title: "done", onTapFun: () {}))
                                  ],
                                ),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: QuestionContainer(),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: size.width * 0.45,
                          child: CustomTextField(
                            controller: controller,
                            hint: 'CVV/CVC',
                            label: 'secureCode',
                            suffix: Showcase.withWidget(
                              key: _three,
                              width: size.width * 0.65,
                              height: 350,
                              targetShapeBorder: const CircleBorder(),
                              container: Container(
                                width: size.width * 0.65,
                                height: 350,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Image.asset(
                                      "assets/images/cvc.png",
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8.0),
                                      child: Text(
                                        "showCase4Des".tr,
                                        maxLines: 2,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      ),
                                    ),
                                    SizedBox(
                                        height: 48,
                                        child: SecondaryButton(
                                            title: "done", onTapFun: () {}))
                                  ],
                                ),
                              ),
                              child: const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: QuestionContainer(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        CustomCheckboxField(
                            check: approve,
                            onChanged: (value) {
                              setState(() {
                                approve = value ?? false;
                              });
                            }),
                        Expanded(
                          child: Text.rich(
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            TextSpan(
                              children: [
                                TextSpan(
                                    text: "saveCard".tr,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall),
                                TextSpan(
                                    text: "secureInfo".tr,
                                    style:
                                        Theme.of(context).textTheme.labelMedium),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: PrimaryButton(title: "pay", onTapFun: () {}),
              )
            ],
          ),
        ),
      ),
    );
  }
}
