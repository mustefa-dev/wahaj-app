import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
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
                            title: experiment.id,
                            description: experiment.text,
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
                            children: experiment.videos
                                .map((video) => GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (builder) =>
                                                    LecturerPage(
                                                        url:
                                                        video.url)));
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
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: size.width - 100,
                                                  child: Text(
                                                    Get.locale!.languageCode == 'ar' ? video.descriptionAR : video.descriptionEN,
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall,
                                                  ),
                                                ),
                                                Text(
                                                  "DESCRIPTION",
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
                  padding: const EdgeInsets.symmetric(vertical: 24.0),
                  child: PrimaryButton(
                      title: "done",
                      onTapFun: () {
                        Navigator.of(context, rootNavigator: true)
                            .pushNamed("/challengeResult");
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




// SizedBox(
//   height: 200,
//   child: Stack(
//     fit: StackFit.expand,
//     children: [
//       const Positioned(
//         top: 0,
//         bottom: 60,
//         child: CustomAppBarWithNoBackground(
//           title: 'generalCulture',
//         ),
//       ),
//       Positioned(
//         top: 100,
//         right: 12,
//         left: 12,
//         child: Container(
//           width: size.width,
//           alignment: Alignment.center,
//           padding: const EdgeInsets.symmetric(
//               horizontal: 14, vertical: 12),
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(16),
//               color: Theme.of(context).cardColor,
//               border:
//               Border.all(width: 1, color: Colors.grey.shade300)),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisSize: MainAxisSize.max,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     SvgPicture.asset("assets/svg/eye.svg", width: 20, color: Theme.of(context).primaryColor,),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 3.0),
//                       child: Text("views".tr, style: Theme.of(context).textTheme.displaySmall!.copyWith(
//                         fontSize: 12
//                       ),),
//                     ),
//                     Text("200".tr, style: Theme.of(context).textTheme.bodySmall,),
//                   ],
//                 ),
//               ),
//
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     SvgPicture.asset("assets/svg/points.svg", color: Theme.of(context).primaryColor,),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 3.0),
//                       child: Text("collectedPoints".tr, style: Theme.of(context).textTheme.displaySmall!.copyWith(
//                           fontSize: 12
//                       ),),
//                     ),
//                     Text("200".tr, style: Theme.of(context).textTheme.bodySmall,),
//                   ],
//                 ),
//               ),
//
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     SvgPicture.asset("assets/svg/chemistry.svg", color: Theme.of(context).primaryColor,),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(vertical: 3.0),
//                       child: Text("experiments".tr, style: Theme.of(context).textTheme.displaySmall!.copyWith(
//                           fontSize: 12
//                       ),),
//                     ),
//                     Text("200".tr, style: Theme.of(context).textTheme.bodySmall,),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ],
//   ),
// ),
