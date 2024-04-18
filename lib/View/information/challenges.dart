import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/models/ChallengeInformation.dart';
import 'package:wahaj/models/enum.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  List<String> rewards = ['grey', 'gold', 'bronze'];
  List<ChallengeModal> list = [
    ChallengeModal(id: 1, title: 'informationBank', description: 'informationBankDesc', color: const Color(0xFF99B6FF), routes: '/informationScreen'),
    ChallengeModal(id: 2, title: 'storiesChallenge', description: 'storiesChallengeDesc', color: const Color(0xFFFF9680), routes: '/informationScreen'),
    ChallengeModal(id: 3, title: 'sciExperiments', description: 'sciExperimentsDesc', color: const Color(0xFFA934BC), routes: '/informationScreen'),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 440,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                    top: 0,
                    child: CustomAppBarWithNoBackground(
                      title: 'information',
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: Colors.white.withOpacity(0.17),
                        ),
                        child: Row(
                          children: [
                            Text('3', style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 5.0),
                              child: Text('points'.tr, style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),),
                            ),
                            SvgPicture.asset("assets/svg/gold.svg")
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 110,
                    right: 12,
                    left: 12,
                    child: Container(
                      width: size.width,
                      height: 310,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          color: const Color(0xFFFFE7C7),
                          image: const DecorationImage(
                              image: AssetImage("assets/images/sun_rays.png")
                          )
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20),
                            child: Text("topWeek".tr,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.displayMedium,),
                          ),
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: rewards.map((e) => Column(
                                  children: [
                                    SizedBox(
                                      height: rewards.indexOf(e) == 1 ? 0 : 45,
                                    ),
                                    Image.asset("assets/images/avatar.png", width: 50,),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                                      child: Text("Student Name", style: Theme.of(context).textTheme.displaySmall,),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(24),
                                          color: Theme.of(context).cardColor
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          SvgPicture.asset("assets/svg/$e.svg"),
                                          const SizedBox(width: 10,),
                                          Text("2000", style: Theme.of(context).textTheme.displaySmall,),
                                        ],
                                      ),
                                    )
                                  ],
                                )).toList(),
                              ),
                              Stack(
                                children: [
                                  Image.asset("assets/images/colm.png"),
                                  Positioned(
                                    bottom: 4,
                                    right: 0,
                                    left: 0,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text("2", style: Theme.of(context).textTheme.displayLarge,),
                                        Text("1", style: Theme.of(context).textTheme.displayLarge!.copyWith(

                                        ),),
                                        Text("3", style: Theme.of(context).textTheme.displayLarge,),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Wrap(
                children: list.map((item) =>  GestureDetector(
                  onTap: () {
                    Navigator.of(context, rootNavigator: true).pushNamed(item.routes, arguments: {
                      'type': ChallengeTypes.values[list.indexOf(item)]
                    });
                  },
                  child: Container(
                    width: item.id == 3 ? size.width : size.width / 2.25,
                    padding: const EdgeInsets.all(24),
                    margin: EdgeInsets.only(bottom: 8, right: item.id == 1 ? 8 : 0),
                    decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(34),
                        border: Border.all(width: 1, color: Theme.of(context).disabledColor)
                    ),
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
                                  image: AssetImage("assets/images/subject-vector.png"),
                                  alignment: Alignment.bottomRight
                              )
                          ),
                          child: SvgPicture.asset("assets/svg/test2.svg", width: 20, height: 20, fit: BoxFit.scaleDown, color: Colors.white,),
                        ),
                        Text(
                            item.title.tr,
                            style: Theme.of(context).textTheme.displaySmall
                        ),
                        const SizedBox(height: 12,),
                        Text(
                            item.description.tr,
                            maxLines: 2,
                            style:
                            Theme.of(context).textTheme.bodySmall
                        ),
                        const SizedBox(height: 12,),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: item.color.withOpacity(0.10),
                              borderRadius: BorderRadius.circular(23)
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                child: Text(
                                  "startChallenge".tr,
                                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                                      color: item.color,
                                      fontSize: 12
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5,),
                              Icon(Icons.arrow_forward, color: item.color, size: 15,)
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )).toList(),
              ),
            ),
            const SizedBox(height: 100,),
          ],
        ),
      ),
    );
  }
}
