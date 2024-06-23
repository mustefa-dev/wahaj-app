import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/information/widget/challenge.dart';
import 'package:wahaj/View/information/widget/topThree.dart';
import 'package:wahaj/Models/ChallengeInformation.dart';
import 'package:wahaj/Models/enum.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  final StudentsController studentsController = Get.find();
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
            // show 2 width
            // not show 2 width
            SizedBox(
              height: studentsController.show ? size.width > 415 ? 430 : 400 :
              size.width > 415 ? 110 : 80,
              child: TopThreeStudentWidget(
                update: () {
                  setState(() {
                  });
                }
              ),
            ),
              Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: list.getRange(0, 2)
                        .map((item) => ChallengeWidget(
                          item: item
                        ))
                        .toList(),
                  ),
                  ChallengeWidget(
                      item: list[2]
                  )
                ],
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
