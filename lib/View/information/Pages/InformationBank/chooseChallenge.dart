import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/enum.dart';
import 'package:wahaj/View/information/Pages/InformationBank/questions.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class ChooseYourChallenge extends StatefulWidget {
  const ChooseYourChallenge({super.key});

  @override
  State<ChooseYourChallenge> createState() => _ChooseYourChallengeState();
}

class _ChooseYourChallengeState extends State<ChooseYourChallenge> {
  Challenge selected = Challenge.normal;

  // NORMAL
  final List<int> steps = [5, 10, 15, 20];
  int step = 5;

  // TIME CHALLENGES
  final List<String> difficulties = ['difficult', 'medium', 'easy'];
  String difficulty = 'medium';

  @override
  void initState() {

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final arguments = (ModalRoute.of(context)?.settings.arguments ??
        <String, dynamic>{}) as Map;
    final String id = arguments['id'];
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'chooseChallengeType'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(2, (index) => GestureDetector(
                      onTap: () {
                        setState(() {
                          selected = Challenge.values[index];
                        });
                      },
                      child: Container(
                        height: 120,
                        width: size.width / 2.2,
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                        decoration: BoxDecoration(
                            border: (selected == Challenge.values[index]) ? Border.all(width: 1.5, color: Theme.of(context).primaryColor) : Border.all(width: 1, color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SvgPicture.asset("assets/svg/${index == 1 ? 'time' : 'quesAns'}.svg",),
                            const SizedBox(height: 15,),
                            Text(Challenge.values[index].name.tr, style: Theme.of(context).textTheme.displaySmall,)
                          ],
                        ),
                      ),
                    )),
                  ),
                  if(selected == Challenge.normal) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 30.0, bottom: 12),
                      child: Text("questionNumber".tr, style: Theme.of(context).textTheme.displaySmall,),
                    ),
                    Container(
                      height: 100,
                      width: size.width,
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(width: 1, color: Colors.grey.shade300),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: size.width,
                            child: Divider(
                              color: Colors.grey.shade300,
                              thickness: 2.5,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: steps.map((e) => GestureDetector(
                              onTap: () {
                                setState(() {
                                  step = e;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(top: 20.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    (step == e) ? Row(
                                      children: [
                                        Icon(Icons.circle, size: 18, color: Theme.of(context).primaryColor,),
                                      ],
                                    ) : SizedBox(
                                      height: 10,
                                      child: VerticalDivider(
                                        color: Theme.of(context).primaryColor,
                                        thickness: 2,
                                      ),
                                    ),
                                    const SizedBox(height: 5,),
                                    Text(
                                        e.toString()
                                    ),
                                  ],
                                ),
                              ),
                            ),).toList(),
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: (size.width / 3.4) * (steps.indexOf(step)),
                                child: Divider(
                                  color: Theme.of(context).primaryColor,
                                  thickness: 4,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],

                  Padding(
                    padding: const EdgeInsets.only(top: 30.0, bottom: 12),
                    child: Text("questionDifficulty".tr, style: Theme.of(context).textTheme.displaySmall,),
                  ),
                  Container(
                    height: 100,
                    width: size.width,
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(width: 1, color: Colors.grey.shade300),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: size.width,
                          child: Divider(
                            color: Colors.grey.shade300,
                            thickness: 2.5,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: difficulties.map((e) => GestureDetector(
                            onTap: () {
                              setState(() {
                                difficulty = e;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(top: 20.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  (difficulty == e) ? Row(
                                    children: [
                                      Icon(Icons.circle, size: 18, color: Theme.of(context).primaryColor,),
                                    ],
                                  ) : SizedBox(
                                    height: 10,
                                    child: VerticalDivider(
                                      color: Theme.of(context).primaryColor,
                                      thickness: 2,
                                    ),
                                  ),
                                  const SizedBox(height: 5,),
                                  Text(
                                      e.tr
                                  ),
                                ],
                              ),
                            ),
                          ),).toList(),
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: (difficulties.indexOf(difficulty) == 2) ? (size.width - 50) : (size.width / 2.2) * (difficulties.indexOf(difficulty)),
                              child: Divider(
                                color: Theme.of(context).primaryColor,
                                thickness: 4,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                ],
              ),
              PrimaryButton(title: "startChallenge", onTapFun: () {
                Navigator.push(context, MaterialPageRoute(builder: (builder) => ChallengeQuestions(id: id, level: difficulty, count: step, challenge: selected, title: 'generalCulture')));
              })
            ]
        ),
      ),
    );
  }
}
