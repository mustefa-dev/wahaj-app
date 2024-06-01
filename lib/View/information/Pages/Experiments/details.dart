import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/IBCategoriyController.dart';
import 'package:wahaj/View/lecturer/lecturerPage.dart';
import 'package:wahaj/View/widget/appbars/appbarNoBG.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/noData.dart';
import 'package:wahaj/View/widget/custom/record.dart';

class ExperimentalDetails extends StatefulWidget {
  final String id;
  final String type;
  const ExperimentalDetails({super.key, required this.id, required this.type});

  @override
  State<ExperimentalDetails> createState() => _ExperimentalDetailsState();
}

class _ExperimentalDetailsState extends State<ExperimentalDetails> {
  final IBCategoryController ibCategoryController = Get.find();
  Future? _future;
  int answer = 0;

  getScientificExp() async => widget.type == "0" ? await ibCategoryController.experimentsDetailsByCategory(widget.id) : await ibCategoryController.experimentsDetailsBySubject(widget.id);

  @override
  void initState() {
    _future = getScientificExp();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Theme.of(context).cardColor
          : Theme.of(context).primaryColorDark,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: CustomAppBarWithNoBackground(
          title: ibCategoryController.scientificExperiment == null ? '' : Get.locale!.languageCode == 'ar' ? ibCategoryController.scientificExperiment!.nameAR: ibCategoryController.scientificExperiment!.nameEN,
        ),
      ),
      body: FutureBuilder(
        future: _future,
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator.adaptive(),
            );
          } else if (snapshot.hasError) {
            print(snapshot.error);
            return const NoDataErrorException();
          }
          return !ibCategoryController.hasExperiments ? const NoDataErrorException() : SingleChildScrollView(
            child: Column(
              children: [
                Column(
                    children: ibCategoryController.scientificExperiment!.experiments
                        .map((experiment) => TabRecord(
                            title: experiment.text,
                            description: '',
                            children: experiment.videos
                                .map((video) => GestureDetector(
                                      onTap: () {
                                        // if(video.url != null) {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (builder) =>
                                                      LecturerPage(
                                                        url:
                                                        "https://ebtikar.maram.iq/videos/TfCAeZ5PHrZiaN91GUPp/manifest.mpd",
                                                        id: video.id,)));
                                        // }
                                      },
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 10.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/images/frame.png",
                                              width: 50,
                                            ),
                                            const SizedBox(
                                              width: 16,
                                            ),
                                            if(video.descriptionAR != null) SizedBox(
                                              width: size.width - 100,
                                              child: Text(
                                                Get.locale!.languageCode == 'ar' ? video.descriptionAR! : video.descriptionEN!,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ))
                                .toList()))
                        .toList()),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24.0),
                  child: PrimaryButton(
                      title: "done",
                      onTapFun: () {
                        // Navigator.of(context, rootNavigator: true)
                        //     .pushNamed("/challengeResult");
                      }),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
