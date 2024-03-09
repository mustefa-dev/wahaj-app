import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/models/TestSection.dart';

class ExamsScreen extends StatefulWidget {
  const ExamsScreen({super.key});

  @override
  State<ExamsScreen> createState() => _ExamsScreenState();
}

class _ExamsScreenState extends State<ExamsScreen> {
  List<TestSection> section = [
    TestSection(
        name: "history",
        description: "۲۴ استفهام في السجلات",
        color: const Color(0xFFFD8A02),
        icon: "history.svg",
        route: "route"),
    TestSection(
        name: "archives",
        description: "۲۴ استفهام محفوظ",
        color: const Color(0xFF099997),
        icon: "archive.svg",
        route: "route")
  ];
  List<Color> colors = [
    const Color(0xFFE6624E),
    const Color(0xFF99B6FF),
    const Color(0xFF6ECED5),
    const Color(0xFFFBBD67),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: section
                    .map((section) => Stack(
                          children: [
                            Container(
                              width: size.width,
                              height: 72,
                              padding: const EdgeInsets.all(16),
                              margin:
                                  const EdgeInsets.only(bottom: 10, top: 15),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(11),
                                  color: section.color.withOpacity(0.08)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 35,
                                        height: 35,
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(7),
                                            color: Theme.of(context).cardColor),
                                        child: SvgPicture.asset(
                                            "assets/svg/${section.icon}"),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        section.description,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      )
                                    ],
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: Colors.grey,
                                    size: 18,
                                  )
                                ],
                              ),
                            ),
                            Positioned(
                              top: 0,
                              width: 100,
                              height: 28,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4, horizontal: 8),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: section.color),
                                child: Text(
                                  section.name.tr,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge!
                                      .copyWith(fontSize: 14),
                                ),
                              ),
                            ),
                          ],
                        ))
                    .toList(),
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                "chooseYourTest".tr,
                style: Theme.of(context).textTheme.displaySmall,
              ),
              Container(
                padding: const EdgeInsets.all(24),
                margin: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [kBoxShadow]),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "${"subject".tr}: ",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Text(
                                  "العربي",
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Row(
                              children: [
                                Text(
                                  "${"chapter".tr}: ",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Text(
                                  "الثالث",
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                        CircularPercentIndicator(
                            radius: 38.0,
                            lineWidth: 4.0,
                            backgroundWidth: 6.0,
                            backgroundColor: const Color(0xffF4F4F4),
                            percent: 0.25,
                            center: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                SvgPicture.asset("assets/svg/test2.svg"),
                                Container(
                                  padding: const EdgeInsets.only(top: 6, right: 8, left: 8, bottom: 2),
                                  margin: const EdgeInsets.only(bottom: 5),
                                  decoration: const BoxDecoration(
                                      color: Color(0xFFF4F4F4),
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(20),
                                          topRight: Radius.circular(20))),
                                  child: Text(
                                    "20%",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            progressColor: const Color(0xFFFAA42D))
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    PrimaryButton(title: "seeTestResult", onTapFun: () {})
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15.0, bottom: 10),
                child: Text(
                  "subjects".tr,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
              ),
              SizedBox(
                height: 156 * 2 + 16,
                child: GridView.count(
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 10,
                  crossAxisCount: 2,
                  childAspectRatio: 190/156,
                  children: List.generate(4, (index) => GestureDetector(
                    onTap: () {
                      Navigator.of(context, rootNavigator: true).pushNamed("/subjectExamResult");
                    },
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(34),
                        border: Border.all(width: 1, color: Theme.of(context).disabledColor)
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            margin: const EdgeInsets.only(bottom: 18),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(26),
                              color: colors[index],
                              image: const DecorationImage(
                                image: AssetImage("assets/images/subject-vector.png"),
                                alignment: Alignment.bottomRight
                              )
                            ),
                            child: SvgPicture.asset("assets/svg/test2.svg", width: 20, height: 20, fit: BoxFit.scaleDown, color: Colors.white,),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "درس جغرافیا",
                                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                  fontSize: 12
                                ),
                              ),
                              Text(
                                "4 ${"chapters".tr}",
                                style:
                                Theme.of(context).textTheme.bodySmall!.copyWith(
                                    fontSize: 12
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
