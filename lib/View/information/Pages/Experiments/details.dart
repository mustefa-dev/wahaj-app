import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class ExperimentalDetails extends StatefulWidget {
  final int id;
  const ExperimentalDetails({super.key, required this.id});

  @override
  State<ExperimentalDetails> createState() => _ExperimentalDetailsState();
}

class _ExperimentalDetailsState extends State<ExperimentalDetails> {
  int answer = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Theme.of(context).cardColor
          : Theme.of(context).primaryColorDark,
      body: Column(
        children: [
          SizedBox(
            height: 240,
            child: Stack(
              fit: StackFit.expand,
              children: [
                const Positioned(
                  top: 0,
                  child: CustomAppBarWithNoBackground(
                    title: 'generalCulture',
                  ),
                ),
                Positioned(
                  top: 120,
                  right: 12,
                  left: 12,
                  child: Container(
                    width: size.width,
                    height: 100,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Theme.of(context).cardColor,
                        border:
                        Border.all(width: 1, color: Colors.grey.shade300)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/svg/eye.svg", color: Theme.of(context).primaryColor,),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 3.0),
                                child: Text("views".tr, style: Theme.of(context).textTheme.displaySmall,),
                              ),
                              Text("200".tr, style: Theme.of(context).textTheme.displaySmall,),
                            ],
                          ),
                        ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/svg/eye.svg", color: Theme.of(context).primaryColor,),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 3.0),
                                child: Text("collectedPoints".tr, style: Theme.of(context).textTheme.displaySmall,),
                              ),
                              Text("200".tr, style: Theme.of(context).textTheme.displaySmall,),
                            ],
                          ),
                        ),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset("assets/svg/eye.svg", color: Theme.of(context).primaryColor,),
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 3.0),
                                child: Text("experiments".tr, style: Theme.of(context).textTheme.displaySmall,),
                              ),
                              Text("200".tr, style: Theme.of(context).textTheme.displaySmall,),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: MediaQuery.of(context).size.width,
            height: size.height - 240,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                    children: ['التجربة الاولى', 'التجربة الثانية']
                        .map((chapter) => TabRecord(
                        title: chapter,
                        description: 'DESCRIPTION',
                        leading: SizedBox(
                          width: 42,
                          height: 42,
                          child: CircularPercentIndicator(
                            radius: 20.0,
                            lineWidth: 3.0,
                            backgroundWidth: 0.5,
                            percent: 0.25,
                            center: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "%",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge!
                                      .copyWith(fontSize: 10),
                                ),
                                Text(
                                  "10",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(fontSize: 14),
                                ),
                              ],
                            ),
                            progressColor: Theme.of(context).primaryColor,
                          ),
                        ),
                        children: ['1', '2']
                            .map((topic) => GestureDetector(
                          onTap: () {
                            Navigator.of(context, rootNavigator: true)
                                .pushNamed("/lecture");
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 10.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset("assets/images/frame.png", width: 50,),
                                const SizedBox(
                                  width: 16,
                                ),
                                Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "NAME",
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    ),
                                    Text(
                                      "سوف تتعلمها معي",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ))
                            .toList()))
                        .toList()),
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: PrimaryButton(
                      title: "done",
                      onTapFun: () {
                        Navigator.of(context, rootNavigator: true)
                            .pushNamed("/challengeResult");
                      }),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}


