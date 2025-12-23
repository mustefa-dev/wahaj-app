import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/SubscriptionModal.dart';
import 'package:wahaj/Services/utils.dart';
import 'package:wahaj/View/payment/qr_code.dart';
import 'package:wahaj/View/payment/widget/method.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/Models/PaymentMethod.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class PaymentMethods extends StatefulWidget {
  final SubscriptionModal subscription;
  const PaymentMethods({super.key, required this.subscription});

  @override
  State<PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<PaymentMethods> {
  PaymentMethod? selected;
  final GlobalKey _one = GlobalKey();
  List<PaymentMethod> methods = [
    PaymentMethod(
      id: 0,
      title: 'method1',
      icon: 'assets/svg/key2.svg',
      active: true,
    ),
    PaymentMethod(
      id: 1,
      title: 'method2',
      icon: 'assets/svg/zain.svg',
      active: false,
    ),
    PaymentMethod(
        id: 2,
        title: 'method3',
        icon: 'assets/svg/bank_card.svg',
        active: false),
  ];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => ShowCaseWidget.of(context).startShowCase([_one]));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: SettingProfileAppBar(title: Get.locale!.languageCode == 'ar' ? widget.subscription.nameAR : widget.subscription.nameEN),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: const Color(0xFF099997).withOpacity(0.07)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ImageWidget(
                          width: 48,
                          height: 48,
                          radius: 16,
                          image: widget.subscription.image,
                        ),
                        const SizedBox(
                          width: 16,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                Get.locale!.languageCode == 'ar' ? widget.subscription.nameAR : widget.subscription.nameEN,
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall!
                                    .copyWith(fontWeight: FontWeight.w700),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 5.0),
                                child: RichText(
                                  textDirection: TextDirection.rtl,
                                  text: TextSpan(
                                    text: "${'price'.tr} ",
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                    children: <TextSpan>[
                                      TextSpan(
                                          text: getFormattedPrice(double.parse(widget.subscription.price)),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall),
                                      TextSpan(
                                          text: ' IQD',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge),
                                    ],
                                  ),
                                ),
                              ),
                              Text(
                                  "${"expirationDate".tr} ${widget.subscription.expirationDate}",
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                              Text(
                                Get.locale!.languageCode == 'ar' ? widget.subscription.descriptionAR : widget.subscription.descriptionEN,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 45,
                  ),
                  ...methods.map((method) => Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              if(method.active) {
                                setState(() {
                                  selected = method;
                                });
                              }
                            },
                            child: (method.id == 0)
                                ? Showcase(
                                    key: _one,
                                    description: 'method1Desc'.tr,
                                    descTextStyle: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                    tooltipBackgroundColor: Colors.white,
                                    targetShapeBorder:
                                        const RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(16)),
                                    ),
                                    tooltipPadding: const EdgeInsets.all(8),
                                    child: Method(
                                        method: method,
                                        match: (selected == method)),
                                  )
                                : Method(
                                    method: method,
                                    match: (selected == method)),
                          ),
                          // if (method.id == 0)
                          //   Padding(
                          //     padding:
                          //         const EdgeInsets.symmetric(vertical: 5.0),
                          //     child: Column(
                          //       children: [
                          //         Row(
                          //           children: [
                          //             Expanded(
                          //               child: Text(
                          //                 "method1Desc".tr,
                          //                 maxLines: 3,
                          //                 style: Theme.of(context)
                          //                     .textTheme
                          //                     .displaySmall,
                          //               ),
                          //             ),
                          //             Row(
                          //               children: [
                          //                 Text(
                          //                   "viewLocation".tr,
                          //                   style: Theme.of(context)
                          //                       .textTheme
                          //                       .headlineSmall,
                          //                 ),
                          //                 const SizedBox(
                          //                   width: 5,
                          //                 ),
                          //                 Icon(
                          //                   Icons.arrow_forward,
                          //                   color:
                          //                       Theme.of(context).primaryColor,
                          //                 ),
                          //               ],
                          //             ),
                          //           ],
                          //         ),
                          //         Padding(
                          //           padding: const EdgeInsets.only(
                          //               top: 20.0, bottom: 8),
                          //           child: Row(
                          //             mainAxisAlignment:
                          //                 MainAxisAlignment.spaceBetween,
                          //             children: [
                          //               SizedBox(
                          //                   width: MediaQuery.of(context)
                          //                           .size
                          //                           .width /
                          //                       2.5,
                          //                   child: Divider(
                          //                     color: Colors.grey.shade200,
                          //                     height: 10,
                          //                   )),
                          //               Text(
                          //                 'or'.tr,
                          //                 style: Theme.of(context)
                          //                     .textTheme
                          //                     .bodySmall,
                          //               ),
                          //               SizedBox(
                          //                   width: MediaQuery.of(context)
                          //                           .size
                          //                           .width /
                          //                       2.5,
                          //                   child: Divider(
                          //                     color: Colors.grey.shade200,
                          //                     height: 10,
                          //                   )),
                          //             ],
                          //           ),
                          //         )
                          //       ],
                          //     ),
                          //   )
                        ],
                      ))
                ],
              ),
              if (selected != null)
                PrimaryButton(
                    title: 'choose',
                    onTapFun: () {
                      if (selected!.id == 0) {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (builder) => const QRCodeMethod()));
                      } else if (selected!.id == 1) {
                      } else {
                        Navigator.of(context, rootNavigator: true)
                            .pushNamed("/creditCardPayment");
                      }
                    })
            ],
          ),
        ),
      ),
    );
  }
}
