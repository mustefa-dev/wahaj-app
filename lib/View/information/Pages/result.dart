import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/Models/ChallengeResult.dart';
import 'package:wahaj/Theme/constant.dart';
import 'package:wahaj/View/information/challenges.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class ChallengeResult extends StatefulWidget {
  final ChallengeResultModal result;
  const ChallengeResult({super.key, required this.result});

  @override
  State<ChallengeResult> createState() => _ChallengeResultState();
}

class _ChallengeResultState extends State<ChallengeResult> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(
          title: 'result',
          bgDefault: false,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                SizedBox(
                  height: 220,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 50),
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(26)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                margin:
                                    const EdgeInsets.only(bottom: 20, top: 20),
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1,
                                        color: Theme.of(context).primaryColor),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Icon(
                                  Icons.share,
                                  color: Theme.of(context).primaryColor,
                                  size: 18,
                                ),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      Text(
                                        "correctAnswer".tr,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        widget.result.correct,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      )
                                    ],
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      Text("wrongAnswer".tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        widget.result.wrong,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      )
                                    ],
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Column(
                                    children: [
                                      Text(
                                        "points".tr,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Text(
                                        widget.result.points,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall,
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  expanded = !expanded;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 2),
                                margin: const EdgeInsets.only(top: 20),
                                decoration: BoxDecoration(
                                    color: Colors.grey.shade300,
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(20))),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      expanded ? "hide".tr : "more".tr,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                    Icon(
                                      expanded
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down_rounded,
                                      color: Colors.grey.shade300,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Positioned(
                        top: 0,
                        child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Theme.of(context)
                                    .primaryColor
                                    .withOpacity(0.17)),
                            child: Image.asset(
                              "assets/images/avatar.png",
                              width: 100,
                            )),
                      ),
                    ],
                  ),
                ),
                if (expanded)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 26),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(12))),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            if (widget.result.skip != null)
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      "skip".tr,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(widget.result.skip!,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall)
                                  ],
                                ),
                              ),
                            const SizedBox(
                              height: 30,
                              child: VerticalDivider(
                                thickness: 1,
                                color: Colors.white,
                              ),
                            ),
                            if (widget.result.falseAns != null)
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text("false".tr,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      widget.result.falseAns!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    )
                                  ],
                                ),
                              ),
                            const SizedBox(
                              height: 30,
                              child: VerticalDivider(
                                thickness: 1,
                                color: Colors.white,
                              ),
                            ),
                            if (widget.result.correctAns != null)
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      "correct".tr,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      widget.result.correctAns!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    )
                                  ],
                                ),
                              )
                          ],
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            if (widget.result.continuingCorrect != null)
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      "continuingCorrectAnswers".tr,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(widget.result.continuingCorrect!,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall)
                                  ],
                                ),
                              ),
                            const SizedBox(
                              height: 30,
                              child: VerticalDivider(
                                thickness: 1,
                                color: Colors.white,
                              ),
                            ),
                            if (widget.result.timeOver != null)
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text("timeOver".tr,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      widget.result.timeOver!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    )
                                  ],
                                ),
                              ),
                            const SizedBox(
                              height: 30,
                              child: VerticalDivider(
                                thickness: 1,
                                color: Colors.white,
                              ),
                            ),
                            if (widget.result.time != null)
                              Expanded(
                                flex: 1,
                                child: Column(
                                  children: [
                                    Text(
                                      "time".tr,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      widget.result.time!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .displaySmall,
                                    )
                                  ],
                                ),
                              )
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (builder) => const ChallengesScreen()),
                    (r) => false);
              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                padding: buttonPadding,
                margin: const EdgeInsets.only(bottom: 15),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    border: Border.all(
                        width: 1, color: Theme.of(context).disabledColor),
                    borderRadius: BorderRadius.circular(46)),
                child: Text(
                  "playAgain".tr,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
