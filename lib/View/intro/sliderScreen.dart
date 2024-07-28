import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';

class SliderScreen extends StatefulWidget {
  static const String id = "/SliderScreen";
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  int current = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CarouselSlider(
                    options: CarouselOptions(
                      height: size.width,
                      initialPage: current,
                      viewportFraction: 1,
                      pageSnapping: true,
                      padEnds: true,
                      autoPlay: true,
                      onPageChanged: (index, reason) => setState(() {
                        current = index;
                      }),
                    ),
                    items: [
                      ...List.generate(
                          3,
                          (index) => Container(
                                width: size.width,
                                padding: const EdgeInsets.all(20),
                                decoration: const BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(
                                            "assets/images/slider.png"))),
                                child: SvgPicture.asset(
                                  "assets/svg/slider${index + 1}.svg",
                                  fit: BoxFit.scaleDown,
                                ),
                              )),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          children: [
                            Text("slider${current + 1}".tr, style: Theme.of(context).textTheme.displayMedium,),
                            const SizedBox(height: 16,),
                            Text("slider${current + 1}Desc".tr,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall,),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 45.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                                3,
                                    (index) => Container(
                                  width: 12,
                                  height: 12,
                                  margin: const EdgeInsets.symmetric(horizontal: 2),
                                  decoration: BoxDecoration(shape: BoxShape.circle,
                                      color: index == current ? Theme.of(context).primaryColor : Theme.of(context).disabledColor ),
                                )),
                          ),
                        ),

                        PrimaryButton(
                          title: "startJourney".tr,
                          onTapFun: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed("/LoginRegisterScreen");
                          },
                        ),
                      ],
                    ),
                  ),


                ]),
          ),
        ));
  }
}
