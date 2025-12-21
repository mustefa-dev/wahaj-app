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
import 'package:wahaj/View/profile/profileScreen.dart';
import 'package:wahaj/View/widget/button/secondaryButton.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/shimmer/shimmerWidgets.dart';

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
  bool isLoading = true;

  getActiveAds() async => await oapsController.getAdsData().whenComplete(() {
        setState(() {
          loading = false;
          isLoading = false;
        });
      });

  @override
  void initState() {
    _future = getActiveAds();
    super.initState();
  }

  double getWidth(Size size) {
    if(size.width > 600) {
      return 380;
    } else if(size.width > 415) {
      return 350;
    }
    return 300;
  }

  double getImageWidth(Size size) {
    if(size.width > 600) {
      return 280;
    } else if(size.width > 415) {
      return 210;
    }
    return 200;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    // Show full height during loading or when data exists
    final showBanner = isLoading || oapsController.list.isNotEmpty;
    return SizedBox(
      height: showBanner ? getWidth(size) : 160,
      child: Stack(
        children: [
          Container(
            height: showBanner ? 240 : 160,
            color: Theme.of(context).primaryColor,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (studentFullDetails.student != null)
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (builder) => const ProfileScreen()));
                      },
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ImageWidget(
                            width: 50,
                            height: 50,
                            image: studentFullDetails.student!.image,
                            shape: BoxShape.circle,
                          ),
                          const SizedBox(
                            width: 7,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "welcome".tr,
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              if (studentFullDetails.student != null)
                                Text(
                                  studentFullDetails.student!.name,
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                            ],
                          )
                        ],
                      ),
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color.fromRGBO(255, 255, 255, 0.15),
                              ),
                              child: SvgPicture.asset(
                                  "assets/svg/notification.svg"),
                            ),
                            // Positioned(
                            //   top: 0,
                            //   child: Container(
                            //     width: 20,
                            //     height: 20,
                            //     alignment: Alignment.center,
                            //     padding: const EdgeInsets.only(top: 2),
                            //     decoration: const BoxDecoration(
                            //       shape: BoxShape.circle,
                            //       color: Color(0xFFFCDAD7),
                            //     ),
                            //     child: Text(
                            //       '1',
                            //       style: Theme.of(context)
                            //           .textTheme
                            //           .labelSmall!
                            //           .copyWith(
                            //               fontWeight: FontWeight.w800,
                            //               fontSize: 14),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 7,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context, rootNavigator: true)
                              .pushNamed("/studentsRanking");
                        },
                        child: Container(
                          width: 50,
                          height: 50,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color.fromRGBO(255, 255, 255, 0.15),
                          ),
                          child: SvgPicture.asset("assets/svg/model.svg"),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ),
          FutureBuilder(
              future: _future,
              builder: (ctx, snapshot) {
                // Loading state - show shimmer
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Positioned(
                    bottom: 0,
                    right: 0,
                    left: 0,
                    child: ShimmerBannerCarousel(),
                  );
                }

                // Error or empty state - show placeholder
                if (snapshot.hasError || oapsController.list.isEmpty) {
                  return const SizedBox();
                }

                // Data loaded - show carousel
                return Positioned(
                        bottom: 0,
                        right: 0,
                        left: 0,
                        child: CarouselSlider(
                            options: CarouselOptions(
                              height: getImageWidth(size),
                              initialPage: current,
                              viewportFraction: (getImageWidth(size) > 210) ? 0.75 : 0.9,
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
                                      onTap: item.url.isNotEmpty ? () async {
                                        try {
                                          await launchUrl(Uri.parse(item.url),
                                              mode: LaunchMode.externalApplication);
                                        } catch (e) {
                                          // Ignore invalid URLs
                                        }
                                      } : null,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 5.0),
                                        child: ImageWidget(
                                          width: size.width,
                                          image: item.image,
                                          height: 300,
                                          radius: 12,
                                        ),
                                      ),
                                    );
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                      );
              })
        ],
      ),
    );
  }
}
