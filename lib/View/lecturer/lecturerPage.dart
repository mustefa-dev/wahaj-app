import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/lecturer/widget/attachments.dart';
import 'package:wahaj/View/lecturer/widget/comments.dart';
import 'package:wahaj/View/lecturer/widget/videoPlayer.dart';

class LecturerPage extends StatefulWidget {
  const LecturerPage({super.key});

  @override
  State<LecturerPage> createState() => _LecturerPageState();
}

class _LecturerPageState extends State<LecturerPage> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  List<String> tabs = ["comments", "attachment"];

  @override
  void initState() {
  _tabController = TabController(length: 2, vsync: this);
  super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Theme.of(context).cardColor,
        title: Text(
          "ست مريم ال علي",
          style: Theme.of(context).textTheme.displaySmall,
        ),
        leading: GestureDetector(
          onTap: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
          child: Container(
            width: 44,
            height: 44,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                border: Border.all(
                    width: 0.7,
                    color: Theme.of(context).colorScheme.secondaryContainer)),
            child: SvgPicture.asset(
              "assets/svg/arrow2.svg",
              color: Theme.of(context).colorScheme.secondaryContainer,
            ),
          ),
        ),
        leadingWidth: 74,
        actions: [
          Container(
            width: 44,
            height: 44,
            padding: const EdgeInsets.all(10),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                border: Border.all(
                    width: 0.7,
                    color: Theme.of(context).colorScheme.secondaryContainer)),
            child: SvgPicture.asset(
              "assets/svg/menu.svg",
              color: Theme.of(context).colorScheme.secondaryContainer,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const VideoPlayerWidget(),
            const SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            height: 15,
                            child: VerticalDivider(
                              color: Theme.of(context).primaryColor,
                              width: 15,
                              thickness: 2,
                            ),
                          ),
                          Text(
                            "description".tr,
                            style: Theme.of(context).textTheme.headlineMedium,
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                                color: Theme.of(context).disabledColor,
                                borderRadius: BorderRadius.circular(16)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SvgPicture.asset("assets/svg/heart2.svg", width: 18, height: 18,),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  "2K",
                                  style:
                                      Theme.of(context).textTheme.displaySmall!.copyWith(
                                        fontSize: 14
                                      ),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 5, horizontal: 10),
                            decoration: BoxDecoration(
                                color: Theme.of(context).disabledColor,
                                borderRadius: BorderRadius.circular(16)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                SvgPicture.asset("assets/svg/arrow_down.svg", width: 18, height: 18,),
                                const SizedBox(
                                  width: 4,
                                ),
                                Text(
                                  "download".tr,
                                  style:
                                      Theme.of(context).textTheme.displaySmall!.copyWith(
                                          fontSize: 14
                                      ),
                                )
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Text.rich(
                      textAlign: TextAlign.start,
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "سوف نتعلم في هذا المنهاج امور كثيرة وعدة باللغة العربية لكي تكون مستعد للأمتحانات القادمة......", style: Theme.of(context).textTheme.bodySmall,),
                          TextSpan(
                            text: "more".tr,
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18,),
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
                      padding: const EdgeInsets.symmetric(vertical: 24.0),
                      child: TabBarView(
                        controller: _tabController,
                        children: const [
                          LecturerCommentsWidget(),
                          LecturerAttachmentsWidget()
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

//
// "more": "More",
// "description": "Description",
// "comments": "Comments",
// "attachment": "Attachment",
// "downloaded": "Downloaded before",
// "subscribeToDownload": "Subscribe to Download"