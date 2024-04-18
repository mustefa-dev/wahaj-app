import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/models/enum.dart';

class InformationScreen extends StatefulWidget {
  const InformationScreen({super.key});

  @override
  State<InformationScreen> createState() => _InformationScreenState();
}

class _InformationScreenState extends State<InformationScreen> {
  List<String> list = ["arabic", "english"];
  String? language = Get.locale!.languageCode == "ar" ? "arabic" : "english";

  @override
  Widget build(BuildContext context) {
    final arguments = (ModalRoute.of(context)?.settings.arguments ??
        <String, dynamic>{}) as Map;
    final ChallengeTypes status = arguments['type'];
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: CustomAppBar(title: status.name.tr),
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
                if(status == ChallengeTypes.storiesChallenge) ...[
                  Row(
                    children: list.map((e) => Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            language = e;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: language == e ? Border.all(width: 1.5, color: Theme.of(context).primaryColor) : Border.all(width: 1, color: Colors.grey.shade300)
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset("assets/images/$e.png", width: 40,),
                              const SizedBox(height: 15,),
                              Text(e.tr, style: Theme.of(context).textTheme.displaySmall,),
                            ],
                          ),
                        ),
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 20,),
                ],
                Text("chooseYourChallenge".tr, style: Theme.of(context).textTheme.displayMedium!.copyWith(fontSize: 16),),
                const SizedBox(height: 20,),
                ...List.generate(5, (index) => Container(
                  width: size.width,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(width: 1, color: Colors.grey.shade200)
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color(0xFF6ECED5),
                            image: const DecorationImage(
                                image: AssetImage("assets/images/subject-vector.png"),
                                alignment: Alignment.bottomRight
                            )
                        ),
                        child: SvgPicture.asset("assets/svg/test2.svg", width: 20, height: 20, fit: BoxFit.scaleDown, color: Colors.white,),
                      ),
                      const SizedBox(width: 15,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("LABEL", style: Theme.of(context).textTheme.displaySmall,),
                          const SizedBox(height: 5,),
                          Text("DESCRIPTION", style: Theme.of(context).textTheme.bodySmall,),
                        ],
                      )
                    ],
                  ),
                )),
              ],
            ),
            PrimaryButton(title: "startChallenge", onTapFun: () {
              Navigator.of(context, rootNavigator: true).pushNamed(
                status == ChallengeTypes.informationBank ? "/chooseChallenge" :
                    status == ChallengeTypes.storiesChallenge ? "/storiesDetails" : "/experimentalDetails"
              );
            })
          ]
        ),
      ),
    );
  }
}
