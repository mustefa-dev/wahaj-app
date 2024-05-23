import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/SubscriptionsController.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  final SubscriptionsController subscriptionsController = Get.find();
  Future? _future;
  bool loading = false;
  String? message;
  String expanded = "";

  getSubscriptionList() async => await subscriptionsController.getSubscriptionList();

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
          if(snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator.adaptive(),);
          } else if (snapshot.hasError) {
            return Text(snapshot.hasError.toString());
          }
          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: 0,
                child: Container(
                  height: 200,
                  width: size.width,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(color: Theme.of(context).primaryColor),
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
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayMedium!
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
                                          color: Colors.white, fontSize: 15),
                                    ))
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Text(
                              "superiorityWahajDesc".tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall!
                                  .copyWith(
                                color: Colors.white,
                              ),
                            )
                          ],
                        ),
                      ),
                      Image.asset(
                        "assets/images/subscription.png",
                        height: 300,
                      ),
                    ],
                  ),
                ),
              ),
              if(subscriptionsController.list.isNotEmpty) Positioned(
                top: 180,
                child: SizedBox(
                  height: size.height,
                  width: size.width,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: subscriptionsController.list.map((item) => GestureDetector(
                        onTap: () {
                          setState(() {
                            expanded = item.id;
                          });
                        },
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.only(bottom: 10),
                              margin: const EdgeInsets.only(top: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                      width: (expanded == item.id) ? 1.5 : 1,
                                      color: (expanded == item.id)
                                          ? (item.id == 1)
                                          ? Theme.of(context)
                                          .colorScheme
                                          .secondary
                                          : Theme.of(context).primaryColor
                                          : Colors.grey.shade300),
                                  color: Colors.white),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14.0),
                                        child: Column(
                                          children: [
                                            const SizedBox(
                                              height: 10,
                                            ),
                                            Text(
                                              Get.locale!.languageCode == 'ar' ? item.subscriptionPackageNameAR : item.subscriptionPackageNameEN,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 16),
                                            ),
                                            SizedBox(
                                              width: 120,
                                              child: Divider(
                                                thickness: 0.4,
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (subscriptionsController.list.indexOf(item) == 0)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 4),
                                          decoration: const BoxDecoration(
                                              gradient: LinearGradient(colors: [
                                                Color(0xFFF9A83D),
                                                Color(0xFFFF9000)
                                              ]),
                                              borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(20),
                                                  bottomRight:
                                                  Radius.circular(20))),
                                          child: Text(
                                            "premiumSubscription".tr,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall!
                                                .copyWith(fontSize: 15),
                                          ),
                                        )
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14.0, vertical: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'item.description',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                        RichText(
                                          textDirection: TextDirection.rtl,
                                          text: TextSpan(
                                            children: <TextSpan>[
                                              TextSpan(
                                                  text: "${'item.price'} ",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .headlineMedium!
                                                      .copyWith(
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      fontSize: 20)),
                                              TextSpan(
                                                  text: 'IQD',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge!
                                                      .copyWith(
                                                      fontWeight:
                                                      FontWeight.w400,
                                                      fontSize: 16)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (expanded == item.id)
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12.0),
                                            child: Text(
                                              "whatYouWillGet".tr,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall!
                                                  .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16),
                                            ),
                                          ),
                                          // FutureBuilder(future: subscriptionsController.subscriptionFeature(expanded.toString()), builder: (ctx, snapshot) {
                                          //   if(snapshot.connectionState == ConnectionState.waiting) {
                                          //     return const Center(child: CircularProgressIndicator.adaptive(),);
                                          //   }
                                          //   return Text("data");
                                          // })
                                          // ...item.features.map((e) => Padding(
                                          //   padding: const EdgeInsets.only(
                                          //       bottom: 4.0),
                                          //   child: Row(
                                          //     children: [
                                          //       Icon(
                                          //         Icons.check,
                                          //         color: Theme.of(context)
                                          //             .primaryColor,
                                          //         size: 16,
                                          //       ),
                                          //       const SizedBox(
                                          //         width: 8,
                                          //       ),
                                          //       Text(
                                          //         e,
                                          //         style: Theme.of(context)
                                          //             .textTheme
                                          //             .bodySmall,
                                          //       )
                                          //     ],
                                          //   ),
                                          // ))
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (expanded == item.id && item.id != 1)
                              Positioned(
                                top: 0,
                                left: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Theme.of(context).primaryColor),
                                  child: const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              )
                          ],
                        ),
                      )).toList(),
                    ),
                  ),
                ),
              ),
              Positioned(
                  bottom: 22,
                  right: 12,
                  left: 12,
                  child: Column(
                    children: [
                      if(message != null)  Text(message!, style: Theme.of(context).textTheme.labelSmall,),
                      const SizedBox(height: 10,),
                      loading ? const Center(child: CircularProgressIndicator.adaptive()) : PrimaryButton(title: 'subscribeNow', onTapFun: () async {
                        String? code = subscriptionsController.list.firstWhere((element) => element.id == expanded).activationCode;
                        if(code == null) return;

                        setState(() {
                          loading = false;
                        });
                        await subscriptionsController.subscribe(code).then((value) {
                          Navigator.pop(context);
                        }).catchError((e) {
                          setState(() {
                            message = e;
                          });
                        }).whecComplete(() {
                          setState(() {
                            loading = false;
                          });
                        });

                      })
                    ],
                  )
              )
            ],
          );
        },
      ),
    );
  }
}
