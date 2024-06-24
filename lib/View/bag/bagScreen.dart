import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/Models/BagSection.dart';
import 'package:wahaj/View/comingSoon.dart';

class BagScreen extends StatefulWidget {
  const BagScreen({super.key});

  @override
  State<BagScreen> createState() => _BagScreenState();
}

class _BagScreenState extends State<BagScreen> {
  final StudentsController studentsController = Get.find();
  List<BagSectionModal> sections = [
    BagSectionModal(
        name: "downloads", icon: "downloads", route: "/downloadedScreen"),
    BagSectionModal(
        name: "favorites", icon: "favorites", route: "/favoriteCourses"),
    BagSectionModal(
        name: "reviews", icon: "reviews", route: "/comingSoonScreen"),
  ];
  List<BagSectionModal> list = [
    BagSectionModal(
        name: "plans", description: "plansDesc", route: "/comingSoonScreen"),
    BagSectionModal(
        name: "ministries",
        description: "ministriesDesc",
        route: "/ministriesScreen"),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12.0),
          child: Column(children: [
            if (studentsController
                .getRecentSubscribed()['date']
                .toString()
                .isNotEmpty)
              Container(
                  width: size.width,
                  padding: const EdgeInsets.all(24),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.07),
                      borderRadius: BorderRadius.circular(34),
                      border: Border.all(
                          width: 1, color: Theme.of(context).disabledColor)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "myCourse".tr,
                              style: Theme.of(context).textTheme.displaySmall,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                "${"remaining".tr} ${Jiffy.parse(studentsController.getRecentSubscribed()['date']).fromNow()} ${"subscriptionExpires".tr} ${studentsController.getRecentSubscribed()['name']}",
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context, rootNavigator: true)
                                    .pushNamed("/bagSubscriptions");
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(23),
                                    border: Border.all(
                                        width: 1,
                                        color: Theme.of(context).primaryColor)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text("learnMore".tr,
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Icon(
                                      Icons.arrow_forward,
                                      color: Theme.of(context).primaryColor,
                                      size: 15,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                          width: size.width * 0.25,
                          child: Image.asset("assets/images/courses.png"))
                    ],
                  )),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: list
                  .map((item) => Expanded(
                        child: GestureDetector(
                          onTap: () {
                            if (item.name == "plans") {
                              Navigator.push(context, MaterialPageRoute(builder: (builder) => ComingSoonScreen(title: "plans")));
                            } else {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed(item.route);
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            margin: EdgeInsets.only(
                                bottom: 8,
                                right: Get.locale!.languageCode == 'en'
                                    ? list.indexOf(item) == 0
                                        ? 8
                                        : 0
                                    : 0,
                                left: Get.locale!.languageCode == 'ar'
                                    ? list.indexOf(item) == 0
                                        ? 8
                                        : 0
                                    : 0),
                            decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(34),
                                border: Border.all(
                                    width: 1,
                                    color: Theme.of(context).disabledColor)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 72,
                                  height: 72,
                                  margin: const EdgeInsets.only(bottom: 12),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(26),
                                      color: const Color(0xFF99B6FF),
                                      image: const DecorationImage(
                                          image: AssetImage(
                                              "assets/images/subject-vector.png"),
                                          alignment: Alignment.bottomRight)),
                                  child: SvgPicture.asset(
                                    "assets/svg/test2.svg",
                                    width: 20,
                                    height: 20,
                                    fit: BoxFit.scaleDown,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(item.name.tr,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall),
                                const SizedBox(
                                  height: 12,
                                ),
                                Text(item.description!.tr,
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ),
                      ))
                  .toList(),
            ),
            IntrinsicHeight(
              child: Row(
                children: sections
                    .map((e) => Expanded(
                          child: GestureDetector(
                            onTap: () {
                              if (e.name == "reviews") {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (builder) =>
                                            const ComingSoonScreen(
                                                title: "reviewsFeature")));
                              } else {
                                Navigator.of(context, rootNavigator: true)
                                    .pushNamed(e.route);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              margin:
                                  const EdgeInsets.only(bottom: 8, right: 5),
                              decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                      width: 1,
                                      color: Theme.of(context).disabledColor)),
                              child: Column(
                                children: [
                                  SvgPicture.asset("assets/svg/${e.icon}.svg"),
                                  const SizedBox(
                                    height: 15,
                                  ),
                                  Text(
                                    e.name.tr,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            )
          ]),
        ),
      ),
    );
  }
}
