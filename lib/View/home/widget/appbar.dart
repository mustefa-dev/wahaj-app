import 'dart:async';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wahaj/Controller/OAPSController.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';

class LayoutHeaderWidget extends StatefulWidget {
  const LayoutHeaderWidget({super.key});

  @override
  State<LayoutHeaderWidget> createState() => _LayoutHeaderWidgetState();
}

class _LayoutHeaderWidgetState extends State<LayoutHeaderWidget> {
  final OAPSController oapsController = Get.find();
  final StudentsController studentFullDetails = Get.find();
  Future? _future;
  int current = 0;
  List<int> items = [1, 2, 3, 4];
  bool loading = false;

  getActiveAds() async => await oapsController.getAdsData().whenComplete(() {
        setState(() {
          loading = false;
        });
      });

  @override
  void initState() {
    _future = getActiveAds();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: Padding(
            padding: EdgeInsets.only(top: 100.0, bottom: 25),
            child: CircularProgressIndicator.adaptive(),
          ));
        }
        return oapsController.list.isEmpty
            ? const SizedBox()
            : SizedBox(
                height: 330,
                child: Stack(
                  children: [
                    Container(
                      height: 240,
                      color: Theme.of(context).primaryColor,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SafeArea(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                if(studentFullDetails.student != null) Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                              image: NetworkImage(
                                                  studentFullDetails.student!.image),
                                            fit: BoxFit.fill
                                          )),
                                    ),
                                    const SizedBox(
                                      width: 7,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "welcome".tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium,
                                        ),
                                        if (studentFullDetails.student !=
                                            null)
                                          Text(
                                            studentFullDetails.student!.name,
                                            style: Theme.of(context)
                                                .textTheme
                                                .labelLarge,
                                          ),
                                      ],
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.of(context, rootNavigator: true)
                                            .pushNamed("/notificationScreen");
                                      },
                                      child: Stack(
                                        children: [
                                          Container(
                                            width: 50,
                                            height: 50,
                                            padding: const EdgeInsets.all(10),
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Color.fromRGBO(
                                                  255, 255, 255, 0.15),
                                            ),
                                            child: SvgPicture.asset(
                                                "assets/svg/notification.svg"),
                                          ),
                                          Positioned(
                                            top: 0,
                                            child: Container(
                                              width: 20,
                                              height: 20,
                                              alignment: Alignment.center,
                                              padding:
                                                  const EdgeInsets.only(top: 2),
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Color(0xFFFCDAD7),
                                              ),
                                              child: Text(
                                                '1',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelSmall!
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.w800,
                                                        fontSize: 14),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 7,
                                    ),
                                    Container(
                                      width: 50,
                                      height: 50,
                                      padding: const EdgeInsets.all(10),
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color:
                                            Color.fromRGBO(255, 255, 255, 0.15),
                                      ),
                                      child: SvgPicture.asset(
                                          "assets/svg/model.svg"),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      left: 0,
                      child: CarouselSlider(
                          options: CarouselOptions(
                            height: 200,
                            initialPage: current,
                            viewportFraction: 0.75,
                            pageSnapping: true,
                            padEnds: true,
                            autoPlay: true,
                            onPageChanged: (index, reason) => setState(() {
                              current = index;
                            }),
                          ),
                          items: [
                            ...oapsController.list.map((item) {
                              return Builder(
                                builder: (BuildContext context) {
                                  return GestureDetector(
                                      onTap: () async {
                                        await launchUrl(Uri.parse(item.url),
                                            mode:
                                                LaunchMode.externalApplication);
                                      },
                                      child: Container(
                                        width: size.width * 0.7,
                                        margin: (current !=
                                                oapsController.list
                                                    .indexOf(item))
                                            ? const EdgeInsets.symmetric(
                                                vertical: 15, horizontal: 16)
                                            : EdgeInsets.zero,
                                        decoration: BoxDecoration(
                                            color: const Color(0xFFFFF5E8),
                                            borderRadius:
                                                BorderRadius.circular(32),
                                            image: DecorationImage(
                                                image: NetworkImage(item.image),
                                                fit: BoxFit.fill)),
                                      ));
                                },
                              );
                            }),
                            if (oapsController.paginagtion != null &&
                                (oapsController.paginagtion!.perPage <
                                    oapsController.paginagtion!.totalPage))
                              Container(
                                  margin: const EdgeInsets.symmetric(
                                      vertical: 15, horizontal: 16),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 15, horizontal: 16),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFF5E8),
                                    borderRadius: BorderRadius.circular(32),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text("viewMore".tr,
                                          textAlign: TextAlign.center),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      loading
                                          ? const CircularProgressIndicator
                                              .adaptive()
                                          : SecondaryButton(
                                              title: "loadMore".tr,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 5),
                                              onTapFun: () async {
                                                setState(() {
                                                  loading = true;
                                                  getActiveAds();
                                                });
                                              }),
                                    ],
                                  ))
                          ]),
                    )
                  ],
                ),
              );
      },
    );
  }
}
