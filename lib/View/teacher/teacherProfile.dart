import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/teacher/widget/appbar.dart';
import 'package:wahaj/View/teacher/widget/brief.dart';
import 'package:wahaj/View/teacher/widget/syllabic.dart';
import 'package:wahaj/View/teacher/widget/tab_body.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class TeacherProfile extends StatefulWidget {
  const TeacherProfile({super.key});

  @override
  State<TeacherProfile> createState() => _TeacherProfileState();
}

class _TeacherProfileState extends State<TeacherProfile>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;
  List<String> tabs = ["lectures", "folders", "syllabic", "brief"];

  @override
  void initState() {
    _tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(160), // Set this height
          child: TeacherProfileAppBar()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        child: Column(
          children: [
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  builder: (context) => BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                      child: Container(
                        height: 250,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(32))),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.close,
                                  color: Colors.black,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "specialDiscount".tr,
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                )
                              ],
                            ),
                            Divider(
                              height: 8,
                              color: Theme.of(context).disabledColor,
                              thickness: 1,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16.0),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/images/announcement.png",
                                    width: 80,
                                    height: 80,
                                  ),
                                  Expanded(
                                      child: Text(
                                    "عرض خصم علی الاشتراك الکلي لمدة یومین لیفوتك عرض خصم علی الاشتراك الکلي لمدة یومین لیفوتك",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall,
                                  ))
                                ],
                              ),
                            ),
                            PrimaryButton(
                                title: "subscribeNow", onTapFun: () {})
                          ],
                        ),
                      )),
                );
              },
              child: Container(
                width: size.width,
                alignment: Alignment.center,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(36),
                    border: Border.all(
                        width: 1, color: Theme.of(context).disabledColor)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset("assets/svg/key.svg"),
                    const SizedBox(
                      width: 8,
                    ),
                    Text(
                      "subscribeWithTeacher".tr,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Theme.of(context).disabledColor),
              child: TabBar(
                controller: _tabController,
                labelPadding: EdgeInsets.zero,
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                indicatorWeight: 0,
                dividerHeight: 0,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      16.0,
                    ),
                    color: Theme.of(context).cardColor,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 15.0,
                          offset: const Offset(0.0, 0.75))
                    ]),
                labelStyle: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(fontWeight: FontWeight.normal, fontSize: 13),
                unselectedLabelStyle:
                    Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontWeight: FontWeight.normal,
                          fontSize: 13,
                        ),
                tabs: tabs
                    .map(
                      (e) => Tab(
                        text: e.tr,
                      ),
                    )
                    .toList(),
              ),
            ),
            SizedBox(
              height: 800,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    ExpandedTabBody(),
                    ExpandedTabBody(),
                    SyllabicWidget(),
                    BriefAboutTeacher()
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tabController!.dispose();
  }
}
