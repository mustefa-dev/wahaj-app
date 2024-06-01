import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/information/Pages/information.dart';
import 'package:wahaj/View/information/widget/topThree.dart';
import 'package:wahaj/Models/ChallengeInformation.dart';
import 'package:wahaj/Models/enum.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  List<ChallengeModal> list = [
    ChallengeModal(
        id: 1,
        title: 'informationBank',
        description: 'informationBankDesc',
        color: const Color(0xFF99B6FF),
        type: ChallengeTypes.informationBank),
    ChallengeModal(
        id: 2,
        title: 'storiesChallenge',
        description: 'storiesChallengeDesc',
        color: const Color(0xFFFF9680),
        type: ChallengeTypes.storiesChallenge),
    ChallengeModal(
        id: 3,
        title: 'sciExperiments',
        description: 'sciExperimentsDesc',
        color: const Color(0xFFA934BC),
        type: ChallengeTypes.sciExperiments),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: size.width > 415 ? 430 : 400,
              child: const TopThreeStudentWidget(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: list
                    .map((item) => GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (builder) =>
                                        InformationScreen(type: item.type)));
                          },
                          child: Container(
                            width:
                                item.id == 3 ? size.width : size.width / 2.25,
                            padding: const EdgeInsets.all(24),
                            margin: EdgeInsets.only(
                                bottom: 8, right: item.id == 1 ? 8 : 0),
                            decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(34),
                                border: Border.all(
                                    width: 1,
                                    color: Theme.of(context).disabledColor)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 72,
                                  height: 72,
                                  margin: const EdgeInsets.only(bottom: 12),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(26),
                                      color: item.color,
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
                                Text(item.title.tr,
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall),
                                const SizedBox(
                                  height: 12,
                                ),
                                Text(item.description.tr,
                                    maxLines: 2,
                                    style:
                                        Theme.of(context).textTheme.bodySmall),
                                const SizedBox(
                                  height: 12,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: item.color.withOpacity(0.10),
                                      borderRadius: BorderRadius.circular(23)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          "startChallenge".tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall!
                                              .copyWith(
                                                  color: item.color,
                                                  fontSize: 12),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Icon(
                                        Icons.arrow_forward,
                                        color: item.color,
                                        size: 15,
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}
