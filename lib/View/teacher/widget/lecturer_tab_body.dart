import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:wahaj/Controller/CoursesController.dart';

class LecturerExpandedTabBody extends StatelessWidget {
  const LecturerExpandedTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    final CoursesController coursesController = Get.find();
    return Column(
        children: coursesController.courseDetails!.subject.chapters
            .map((chapter) => Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: ExpansionTile(
                    shape: const RoundedRectangleBorder(
                        side: BorderSide(color: Colors.grey, width: 1),
                        borderRadius: BorderRadius.all(Radius.circular(20))),
                    collapsedShape: const RoundedRectangleBorder(
                        side: BorderSide(color: Colors.grey, width: 0.65),
                        borderRadius: BorderRadius.all(Radius.circular(20))),
                    trailing: SvgPicture.asset("assets/svg/arrow3.svg"),
                    iconColor: Theme.of(context).disabledColor,
                    collapsedIconColor: Theme.of(context).disabledColor,
                    initiallyExpanded: true,
                    childrenPadding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 12),
                    leading: Container(
                      width: 35,
                      height: 35,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(width: 1.2, color: Theme.of(context).primaryColor)
                      ),
                      child: SvgPicture.asset(
                        "assets/svg/play.svg",
                        width: 20,
                        height: 20,
                      ),
                    ),
                    title: Text(
                      "الفصل ${chapter.sequence}",
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    subtitle: Text(
                      Get.locale!.languageCode == "ar"
                          ? chapter.nameAR
                          : chapter.nameEN,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    children: chapter.topics
                        .map((topic) => GestureDetector(
                              onTap: () {
                                Navigator.of(context, rootNavigator: true)
                                    .pushNamed("/lecture");
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        children: [
                                          Container(
                                            width: 30,
                                            height: 30,
                                            padding: const EdgeInsets.all(7),
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(width: 1.2, color:Theme.of(context)
                                                    .disabledColor)
                                            ),
                                            child: SvgPicture.asset(
                                              "assets/svg/play.svg",
                                              width: 17,
                                              height: 17,
                                            ),
                                          ),
                                          if(chapter.topics.indexOf(topic) == chapter.topics.length) SizedBox(
                                            width: 20,
                                            height: 31,
                                            child: VerticalDivider(
                                              width: 10,
                                              thickness: 1,
                                              color: Theme.of(context)
                                                  .disabledColor,
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 16,
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            Get.locale!.languageCode == "ar"
                                                ? topic.nameAR
                                                : topic.nameEN,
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
                                      )
                                    ],
                                  ),
                                  Container(
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(24),
                                        border: Border.all(
                                            width: 1,
                                            color: Theme.of(context)
                                                .disabledColor)),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 3.0),
                                          child: SvgPicture.asset(
                                            "assets/svg/clock.svg",
                                            width: 18,
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 8,
                                        ),
                                        Text(
                                          "30:10 د",
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineSmall!
                                              .copyWith(
                                                  fontWeight:
                                                      FontWeight.normal),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ))
                        .toList(),
                  ),
                ))
            .toList());
  }
}

// Column(
//   children: <Widget>[
//     ExpansionTile(
//       shape: const RoundedRectangleBorder(
//           side:
//               BorderSide(color: Colors.grey, width: 1),
//           borderRadius: BorderRadius.all(Radius.circular(20))),
//       collapsedShape: const RoundedRectangleBorder(
//           side: BorderSide(
//               color: Colors.grey, width: 0.65),
//           borderRadius: BorderRadius.all(Radius.circular(20))),
//       trailing: SvgPicture.asset("assets/svg/arrow3.svg"),
//       iconColor: Theme.of(context).disabledColor,
//       collapsedIconColor: Theme.of(context).disabledColor,
//       initiallyExpanded: true,
//       childrenPadding:
//           const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
//       leading: SizedBox(
//         width: 42,
//         height: 42,
//         child: CircularPercentIndicator(
//           radius: 20.0,
//           lineWidth: 3.0,
//           backgroundWidth: 0.5,
//           percent: 0.25,
//           center: Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 "%",
//                 style: Theme.of(context)
//                     .textTheme
//                     .bodyLarge!
//                     .copyWith(fontSize: 10),
//               ),
//               Text(
//                 "10",
//                 style: Theme.of(context)
//                     .textTheme
//                     .headlineSmall!
//                     .copyWith(fontSize: 14),
//               ),
//             ],
//           ),
//           progressColor: Theme.of(context).primaryColor,
//         ),
//       ),
//       title: Text(
//         "الفصل الاول",
//         style: Theme.of(context).textTheme.displaySmall,
//       ),
//       subtitle: Text(
//         "القطوع المخروطية)/القطع المكافئ",
//         style: Theme.of(context).textTheme.bodySmall,
//       ),
//       children: List.generate(3, (index) => GestureDetector(
//         onTap: () {
//           Navigator.of(context, rootNavigator: true)
//               .pushNamed("/lecture");
//         },
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Column(
//                   children: [
//                     Container(
//                       width: 32,
//                       height: 32,
//                       padding: const EdgeInsets.all(5),
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: index == 0 ? Theme.of(context).primaryColor : Theme.of(context).disabledColor),
//                       child: SvgPicture.asset(index == 0 ? "assets/svg/checkmark.svg" : "assets/svg/lock.svg"),
//                     ),
//                     SizedBox(
//                       width: 20,
//                       height: 31,
//                       child: VerticalDivider(
//                         width: 10,
//                         thickness: 1,
//                         color: Theme.of(context).disabledColor,
//                       ),
//                     )
//                   ],
//                 ),
//                 const SizedBox(
//                   width: 16,
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "نبذة سريعة عن الفصول",
//                       style: Theme.of(context).textTheme.displaySmall,
//                     ),
//                     Text(
//                       "سوف تتعلمها معي",
//                       style: Theme.of(context).textTheme.bodySmall,
//                     ),
//                   ],
//                 )
//               ],
//             ),
//             Container(
//               alignment: Alignment.center,
//               padding:
//               const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(24),
//                   border: Border.all(
//                       width: 1, color: Theme.of(context).disabledColor)),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 3.0),
//                     child: SvgPicture.asset(
//                       "assets/svg/clock.svg",
//                       width: 18,
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 8,
//                   ),
//                   Text(
//                     "30:10 د",
//                     style: Theme.of(context)
//                         .textTheme
//                         .headlineSmall!
//                         .copyWith(fontWeight: FontWeight.normal),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       )).toList(),
//     ),
//     Padding(
//       padding: const EdgeInsets.symmetric(vertical: 10.0),
//       child: ExpansionTile(
//         shape: const RoundedRectangleBorder(
//             side:
//             BorderSide(color: Colors.grey, width: 1),
//             borderRadius: BorderRadius.all(Radius.circular(20))),
//         collapsedShape: const RoundedRectangleBorder(
//             side: BorderSide(
//                 color: Colors.grey, width: 0.65),
//             borderRadius: BorderRadius.all(Radius.circular(20))),
//         trailing: SvgPicture.asset("assets/svg/arrow3.svg"),
//         iconColor: Theme.of(context).disabledColor,
//         collapsedIconColor: Theme.of(context).disabledColor,
//         childrenPadding:
//         const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
//         leading: SizedBox(
//           width: 42,
//           height: 42,
//           child: CircularPercentIndicator(
//             radius: 20.0,
//             lineWidth: 3.0,
//             backgroundWidth: 0.5,
//             percent: 0.25,
//             center: Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   "%",
//                   style: Theme.of(context)
//                       .textTheme
//                       .bodyLarge!
//                       .copyWith(fontSize: 10),
//                 ),
//                 Text(
//                   "10",
//                   style: Theme.of(context)
//                       .textTheme
//                       .headlineSmall!
//                       .copyWith(fontSize: 14),
//                 ),
//               ],
//             ),
//             progressColor: Theme.of(context).primaryColor,
//           ),
//         ),
//         title: Text(
//           "الفصل الثاني",
//           style: Theme.of(context).textTheme.displaySmall,
//         ),
//         subtitle: Text(
//           "القطوع المخروطية)/القطع المكافئ",
//           style: Theme.of(context).textTheme.bodySmall,
//         ),
//         children: List.generate(3, (index) => Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Column(
//                   children: [
//                     Container(
//                       width: 32,
//                       height: 32,
//                       padding: const EdgeInsets.all(5),
//                       decoration: BoxDecoration(
//                           shape: BoxShape.circle,
//                           color: index == 0 ? Theme.of(context).primaryColor : Theme.of(context).disabledColor),
//                       child: SvgPicture.asset(index == 0 ? "assets/svg/checkmark.svg" : "assets/svg/lock.svg"),
//                     ),
//                     SizedBox(
//                       width: 20,
//                       height: 31,
//                       child: VerticalDivider(
//                         width: 10,
//                         thickness: 1,
//                         color: Theme.of(context).disabledColor,
//                       ),
//                     )
//                   ],
//                 ),
//                 const SizedBox(
//                   width: 16,
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "نبذة سريعة عن الفصول",
//                       style: Theme.of(context).textTheme.displaySmall,
//                     ),
//                     Text(
//                       "سوف تتعلمها معي",
//                       style: Theme.of(context).textTheme.bodySmall,
//                     ),
//                   ],
//                 )
//               ],
//             ),
//             Container(
//               alignment: Alignment.center,
//               padding:
//               const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//               decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(24),
//                   border: Border.all(
//                       width: 1, color: Theme.of(context).disabledColor)),
//               child: Row(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 3.0),
//                     child: SvgPicture.asset(
//                       "assets/svg/clock.svg",
//                       width: 18,
//                     ),
//                   ),
//                   const SizedBox(
//                     width: 8,
//                   ),
//                   Text(
//                     "30:10 د",
//                     style: Theme.of(context)
//                         .textTheme
//                         .headlineSmall!
//                         .copyWith(fontWeight: FontWeight.normal),
//                   )
//                 ],
//               ),
//             )
//           ],
//         )).toList(),
//       ),
//     ),
//     ExpansionTile(
//       shape: const RoundedRectangleBorder(
//           side:
//           BorderSide(color: Colors.grey, width: 1),
//           borderRadius: BorderRadius.all(Radius.circular(20))),
//       collapsedShape: const RoundedRectangleBorder(
//           side: BorderSide(
//               color: Colors.grey, width: 0.65),
//           borderRadius: BorderRadius.all(Radius.circular(20))),
//       trailing: SvgPicture.asset("assets/svg/arrow3.svg"),
//       iconColor: Theme.of(context).disabledColor,
//       collapsedIconColor: Theme.of(context).disabledColor,
//       leading: Container(
//         width: 42,
//         height: 42,
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           border: Border.all(width: 1, color: Theme.of(context).disabledColor)
//         ),
//         child: SvgPicture.asset("assets/svg/lock.svg",)
//       ),
//       title: Text(
//         "الفصل الثالث",
//         style: Theme.of(context).textTheme.displaySmall,
//       ),
//       subtitle: Text(
//         "القطوع المخروطية)/القطع المكافئ",
//         style: Theme.of(context).textTheme.bodySmall,
//       ),
//       children: [],
//     ),
//   ],
// ),
