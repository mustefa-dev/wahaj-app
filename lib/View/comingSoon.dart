import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ComingSoonScreen extends StatelessWidget {
  final String title;
  const ComingSoonScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF034A49),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
              bottom: 500,
              right: 0,
              left: 0,
              child: SvgPicture.asset("assets/svg/CS2.svg")),
          SvgPicture.asset("assets/svg/CS3.svg"),
          Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: SvgPicture.asset(
                "assets/svg/CS1.svg",
                height: 500,
              )),
          Positioned(
            bottom: 120,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
                    decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          width: 3,
                          color: const Color(0xFF034A49),
                        )),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFF034A49),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                SvgPicture.asset("assets/svg/hourglass2.svg"),
                                Text(
                                  "weAreStillWorking".tr,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge!
                                      .copyWith(fontSize: 14),
                                ),
                              ],
                            )),
                        const SizedBox(
                          width: 5,
                        ),
                        Text(
                          title.tr,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium!
                              .copyWith(
                                fontSize: 14,
                                color: const Color(0xFF034A49),
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20,),
                  Text(
                    "comingSoonDesc".tr,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displaySmall,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
