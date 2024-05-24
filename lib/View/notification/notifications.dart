import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:wahaj/Controller/NotificationsController.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'dart:math' as math;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationsController notificationsController = Get.find();
  Future? _future;

  getNotificationList() async =>
      await notificationsController.notificationsList();

  @override
  void initState() {
    _future = getNotificationList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(MediaQuery.of(context).size.width, 60),
          child: const CustomAppBar(title: 'notifications')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: FutureBuilder(
            future: _future,
            builder: (ctx, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.0),
                    child: CircularProgressIndicator.adaptive(),
                  ),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Text(
                    snapshot.error.toString(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                );
              }
              return Column(
                children: notificationsController.list
                    .map((e) => Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                      color: Color((math.Random().nextDouble() *
                                                  0xFFFFFF)
                                              .toInt())
                                          .withOpacity(0.17),
                                      borderRadius: BorderRadius.circular(14)),
                                  child:
                                      SvgPicture.asset("assets/svg/bronze.svg"),
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                Get.locale!.languageCode == 'ar'
                                                    ? e.titleAR
                                                    : e.titleEN,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              ),
                                              // if (e.isShown == "0")
                                              //   Container(
                                              //     width: 10,
                                              //     height: 10,
                                              //     margin: const EdgeInsets
                                              //         .symmetric(
                                              //         horizontal: 10),
                                              //     decoration: BoxDecoration(
                                              //       shape: BoxShape.circle,
                                              //       border: Border.all(
                                              //         width: 1,
                                              //         color: Theme.of(context)
                                              //             .primaryColor,
                                              //       ),
                                              //       color: Theme.of(context)
                                              //           .primaryColor,
                                              //     ),
                                              //   )
                                            ],
                                          ),
                                          Text(
                                            Jiffy.parse(e.createdAt)
                                                .fromNow()
                                                .toString(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ),
                                      Text(
                                        Get.locale!.languageCode == 'ar'
                                            ? e.bodyAR
                                            : e.bodyEN,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Divider(
                              color: Colors.grey.shade300,
                              height: 30,
                            )
                          ],
                        ))
                    .toList(),
              );
            }),
      ),
    );
  }
}
