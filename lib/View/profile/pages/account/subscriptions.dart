import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SubscriptionsController.dart';
import 'package:wahaj/Services/utils.dart';
import 'package:wahaj/View/payment/methods.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final SubscriptionsController subscriptionsController = Get.find();
  Future? _future;
  bool loadingMore = false;
  String expanded = "";

  getSubscriptionList() async => subscriptionsController.getSubscriptionList().whenComplete(() {
        setState(() {
          loadingMore = false;
        });
      });

  @override
  void initState() {
    _future = getSubscriptionList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBarWithNoBackground(
          title: 'subscription',
        ),
      ),
      body: FutureBuilder(
        future: _future,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return const NoDataErrorException();
          }
          return !subscriptionsController.hasData
              ? const NoDataErrorException()
              : Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                child: Container(
                  height: 200,
                  width: size.width,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration:
                      BoxDecoration(color: Theme.of(context).primaryColor),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Text(
                                    "superiorityWahaj".tr,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(color: Colors.white),
                                  ),
                                ),
                                Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(14),
                                        color: Theme.of(context)
                                            .colorScheme
                                            .secondary),
                                    child: Text(
                                      "distinctive".tr,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall!
                                          .copyWith(
                                              color: Colors.white,
                                              fontSize: 12),
                                    ))
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Text(
                              "superiorityWahajDesc".tr,
                              maxLines: 3,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall!
                                  .copyWith(
                                    color: Colors.white,
                                  ),
                            )
                          ],
                        ),
                      ),
                      Image.asset(
                        "assets/images/subscription.png",
                        height: size.width > 415 ? 200 : 150,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                      top: 180,
                      child: SizedBox(
                        height: size.height,
                        width: size.width,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(children: [
                            ...subscriptionsController.subscriptionPackage!.subscriptions
                                .map((item) => GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          expanded = item.id;
                                        });
                                      },
                                      child: Stack(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.only(
                                                bottom: 10),
                                            margin:
                                                const EdgeInsets.only(top: 10),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                    width: (expanded == item.id)
                                                        ? 1
                                                        : 0.5,
                                                    color: (expanded == item.id)
                                                        ? (item.id == "1")
                                                            ? Theme.of(context)
                                                                .colorScheme
                                                                .secondary
                                                            : Theme.of(context)
                                                                .primaryColor
                                                        : Colors.grey.shade300),
                                                color: Theme.of(context)
                                                    .cardColor),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 10.0),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const SizedBox(
                                                            height: 10,
                                                          ),
                                                          Text(
                                                            Get.locale!.languageCode ==
                                                                    'ar'
                                                                ? item.nameAR
                                                                : item.nameEN,
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displaySmall!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                    fontSize:
                                                                        16),
                                                          ),
                                                          SizedBox(
                                                            width: 120,
                                                            child: Divider(
                                                              thickness: 0.4,
                                                              color: Colors.grey
                                                                  .shade300,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    if (subscriptionsController
                                                            .subscriptionPackage!.subscriptions
                                                            .indexOf(item) ==
                                                        0)
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 16,
                                                                vertical: 4),
                                                        decoration: BoxDecoration(
                                                            gradient:
                                                                const LinearGradient(colors: [
                                                              Color(0xFFF9A83D),
                                                              Color(0xFFFF9000)
                                                            ]),
                                                            borderRadius: Get
                                                                        .locale!
                                                                        .languageCode ==
                                                                    'ar'
                                                                ? const BorderRadius.only(
                                                                    topLeft:
                                                                        Radius.circular(
                                                                            20),
                                                                    bottomRight:
                                                                        Radius.circular(
                                                                            20))
                                                                : const BorderRadius.only(
                                                                    bottomLeft:
                                                                        Radius.circular(20),
                                                                    topRight: Radius.circular(20))),
                                                        child: Text(
                                                          "premiumSubscription"
                                                              .tr,
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .displaySmall!
                                                                  .copyWith(
                                                                      fontSize:
                                                                          15),
                                                        ),
                                                      )
                                                  ],
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 14.0,
                                                      vertical: 4),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          Get.locale!.languageCode ==
                                                                  'ar'
                                                              ? item
                                                                  .descriptionAR
                                                              : item
                                                                  .descriptionEN,
                                                          textAlign:
                                                              TextAlign.justify,
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodySmall,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        width: 10,
                                                      ),
                                                      RichText(
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        text: TextSpan(
                                                          children: <TextSpan>[
                                                            TextSpan(
                                                                text:
                                                                    "${getFormattedPrice(double.parse(item.price))} ",
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .headlineMedium!
                                                                    .copyWith(
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w600,
                                                                        fontSize:
                                                                            20)),
                                                            TextSpan(
                                                                text: Get.locale!
                                                                            .languageCode ==
                                                                        'ar'
                                                                    ? 'د.ع '
                                                                    : ' IQD',
                                                                style: Theme.of(
                                                                        context)
                                                                    .textTheme
                                                                    .bodyLarge!
                                                                    .copyWith(
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        fontSize:
                                                                            16)),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (expanded == item.id)
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 12),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  vertical:
                                                                      12.0),
                                                          child: Text(
                                                            "whatYouWillGet".tr,
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .displaySmall!
                                                                .copyWith(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize:
                                                                        16),
                                                          ),
                                                        ),
                                                        ...(Get.locale!.languageCode == 'ar' ? item.featuresAR : item.featuresEN).map((e) => Padding(
                                                          padding:
                                                          const EdgeInsets
                                                              .only(
                                                              bottom:
                                                              3.0),
                                                          child: Text(
                                                            "- $e",
                                                            style: Theme.of(
                                                                context)
                                                                .textTheme
                                                                .bodySmall,
                                                          ),
                                                        )),
                                                      ],
                                                    ),
                                                  ),
                                              ],
                                            ),
                                          ),
                                          if (expanded == item.id &&
                                              item.id != "1")
                                            Positioned(
                                              top: 0,
                                              left: 0,
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                                child: const Icon(
                                                  Icons.check,
                                                  color: Colors.white,
                                                  size: 18,
                                                ),
                                              ),
                                            )
                                        ],
                                      ),
                                    )),
                            const SizedBox(
                              height: 10,
                            ),
                            if(subscriptionsController.hasMore) loadingMore ? const Center(child: CircularProgressIndicator.adaptive(),) : SecondaryButton(title: 'loadMore', onTapFun: () async {
                              print("object");
                              setState(() {
                                loadingMore = true;
                              });
                              getSubscriptionList();

                            }),
                            const SizedBox(height: 10,),
                            if(expanded.isNotEmpty) PrimaryButton(
                                title: 'subscribeNow',
                                onTapFun: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                      builder: (builder) =>
                                          PaymentMethods(subscription: subscriptionsController.subscriptionPackage!.subscriptions.firstWhere((element) => element.id == expanded),)));
                                }),

                            const SizedBox(height: 350,)
                          ]),
                        ),
                      ),
                    ),
            ],
          );
        },
      ),
    );
  }
}
