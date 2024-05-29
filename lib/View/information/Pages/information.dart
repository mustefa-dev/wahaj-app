import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/IBCategoriyController.dart';
import 'package:wahaj/View/information/Pages/Experiments/details.dart';
import 'package:wahaj/View/information/Pages/Stories/details.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/Models/enum.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class InformationScreen extends StatefulWidget {
  final ChallengeTypes type;
  const InformationScreen({super.key, required this.type});

  @override
  State<InformationScreen> createState() => _InformationScreenState();
}

class _InformationScreenState extends State<InformationScreen> {
  final IBCategoryController ibCategoryController = Get.find();
  List<String> stories = ["arabic", "english"];
  List<String> experiment = ["non-academic", "academic"];
  String? language = Get.locale!.languageCode == "ar" ? "arabic" : "english";
  String exp = "non-academic";
  Future? _future;
  String? id;

  getTypes() async {
    id = null;
    if (widget.type == ChallengeTypes.informationBank) {
      return await ibCategoryController.informationQuestion();
    } else if (widget.type == ChallengeTypes.storiesChallenge) {
      return await ibCategoryController.stories();
    } else {
      return await ibCategoryController
          .scientificExperiments(experiment.indexOf(exp));
    }
  }

  @override
  void initState() {
    _future = getTypes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: CustomAppBar(title: widget.type.name.tr),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.type == ChallengeTypes.storiesChallenge)
                      IntrinsicHeight(
                        child: Row(
                          children: stories
                              .map((e) => Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          language = e;
                                          _future = getTypes();
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 20),
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 2),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            border: language == e
                                                ? Border.all(
                                                    width: 1.5,
                                                    color: Theme.of(context)
                                                        .primaryColor)
                                                : Border.all(
                                                    width: 1,
                                                    color: Colors.grey.shade300)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/images/$e.png",
                                              width: 40,
                                            ),
                                            const SizedBox(
                                              height: 15,
                                            ),
                                            Text(
                                              e.tr,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ))
                              .toList(),
                        ),
                      ),
                    if (widget.type == ChallengeTypes.sciExperiments)
                      IntrinsicHeight(
                        child: Row(
                          children: experiment
                              .map((e) => Expanded(
                                    child: GestureDetector(
                                      onTap: () {
                                        print(e);
                                        setState(() {
                                          exp = e;
                                          _future = getTypes();
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 20),
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 2),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            border: exp == e
                                                ? Border.all(
                                                    width: 1.5,
                                                    color: Theme.of(context)
                                                        .primaryColor)
                                                : Border.all(
                                                    width: 1,
                                                    color: Colors.grey.shade300)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              e.tr,
                                              textAlign: TextAlign.center,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                            const SizedBox(
                                              height: 5,
                                            ),
                                            Container(
                                              padding: const EdgeInsets.all(12),
                                              decoration: BoxDecoration(
                                                  color: Colors.grey.shade200,
                                                  shape: BoxShape.circle),
                                              child: SvgPicture.asset(
                                                "assets/svg/$e.svg",
                                                width: 20,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ))
                              .toList(),
                        ),
                      ),
                    if (widget.type != ChallengeTypes.informationBank)
                      const SizedBox(
                        height: 20,
                      ),
                    Text(
                      "chooseYourChallenge".tr,
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(fontSize: 16),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    FutureBuilder(
                        future: _future,
                        builder: (ctx, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 15.0),
                                child: CircularProgressIndicator.adaptive(),
                              ),
                            );
                          } else if (snapshot.hasError) {
                            print(snapshot.error);
                            return const NoDataErrorException();
                          }
                          return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: (widget.type ==
                                          ChallengeTypes.storiesChallenge
                                      ? language == 'arabic'
                                          ? ibCategoryController.ar_stories
                                          : ibCategoryController.en_stories
                                      : ibCategoryController.list)
                                  .map((e) => GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            id = e.id;
                                          });
                                        },
                                        child: Container(
                                          width: size.width,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 14),
                                          margin:
                                              const EdgeInsets.only(bottom: 10),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border: Border.all(
                                                  width: 1,
                                                  color: id == e.id
                                                      ? Theme.of(context)
                                                          .primaryColor
                                                      : Colors.grey.shade200)),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: 52,
                                                height: 52,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                    color:
                                                        const Color(0xFF6ECED5),
                                                    image: const DecorationImage(
                                                        image: AssetImage(
                                                            "assets/images/subject-vector.png"),
                                                        alignment: Alignment
                                                            .bottomRight)),
                                                child: SvgPicture.asset(
                                                  "assets/svg/test2.svg",
                                                  width: 20,
                                                  height: 20,
                                                  fit: BoxFit.scaleDown,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              const SizedBox(
                                                width: 15,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    Get.locale!.languageCode ==
                                                            'ar'
                                                        ? e.nameAR
                                                        : e.nameEN,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall,
                                                  ),
                                                  const SizedBox(
                                                    height: 5,
                                                  ),
                                                  Text(
                                                    "DESCRIPTION",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall,
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ))
                                  .toList());
                        }),
                  ],
                ),
              ),
            ),
            if (id != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 75.0),
                child: PrimaryButton(
                    title: "startChallenge",
                    onTapFun: () {
                      if (widget.type == ChallengeTypes.informationBank) {
                        Navigator.of(context, rootNavigator: true).pushNamed(
                            "/chooseChallenge",
                            arguments: {'id': id!});
                      } else if (widget.type ==
                          ChallengeTypes.storiesChallenge) {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (builder) => StoriesDetails(id: id!)));
                      } else {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (builder) =>
                                    ExperimentalDetails(id: id!, type: experiment.indexOf(exp).toString(),)));
                      }
                    }),
              )
          ],
        ),
      ),
    );
  }
}
