import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentsController.dart';
import 'package:wahaj/View/ranking/ranking.dart';
import 'package:wahaj/View/widget/custom/image.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class TopThreeExamWidget extends StatefulWidget {
  const TopThreeExamWidget({super.key});

  @override
  State<TopThreeExamWidget> createState() => _TopThreeExamWidgetState();
}

class _TopThreeExamWidgetState extends State<TopThreeExamWidget> {
  final StudentsController studentsController = Get.find();
  Future? _future;

  getThreeStudent() async => studentsController.topThreeStudents();

  @override
  void initState() {
    _future = getThreeStudent();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return FutureBuilder(future: _future, builder: (ctx, snapshot) {
      if (snapshot.connectionState == ConnectionState.waiting) {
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
      return studentsController.topThree.isEmpty ? const NoDataErrorException() : Container(
        width: size.width,
        height: 250,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: const Color(0xFFFFE7C7),
            image: const DecorationImage(
                image: AssetImage("assets/images/sun_rays.png")
            )
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("firstThisWeek".tr, style: Theme.of(context).textTheme.displaySmall!.copyWith(
                  color: Theme.of(context).brightness == Brightness.light ? const Color(0xFF27272A) : Colors.black
                ),),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (builder) => const StudentsRanking()));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8)
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset("assets/svg/rank.svg"),
                        const SizedBox(width: 5,),
                        Text("studentClassification".tr, style: Theme.of(context).textTheme.headlineSmall,)
                      ],
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 12,),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: studentsController.topThree.map((item) => Container(
                  width: 120,
                  height: 150,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white
                  ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ImageWidget(
                          width: 50,
                          height: 50,
                          image: item.image,
                          shape: BoxShape.circle,
                        ),
                        const SizedBox(height: 8,),
                        Text(item.name, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall!.copyWith(
                            color: const Color(0xFF27272A)
                        )),
                        const SizedBox(height: 8,),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(item.ibPoints, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall!.copyWith(
                              fontSize: 14,
                                color: const Color(0xFF27272A)
                            ),),
                            const SizedBox(width: 5,),
                            Text('points'.tr, style: Theme.of(context).textTheme.displaySmall!.copyWith(
                                fontSize: 12,
                              color: const Color(0xFF27272A)
                            ),),
                          ],
                        )
                      ],
                    ))).toList()
              ),
            ),
          ],
        ),
      );
    });
  }
}
