import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Models/ChallengeInformation.dart';
import 'package:wahaj/View/comingSoon.dart';
import 'package:wahaj/View/information/Pages/information.dart';

class ChallengeWidget extends StatelessWidget {
  final ChallengeModal item;
  const ChallengeWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return InkWell(
      onTap: () {
        if(item.id == 3) {
          Navigator.push(context, MaterialPageRoute(builder: (builder) => const ComingSoonScreen(title: "sciExperiments")));
        } else {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (builder) =>
                      InformationScreen(type: item.type)));
        }
      },
      child: Container(
        width:
        item.id == 3 ? size.width : size.width / 2.25,
        padding: const EdgeInsets.all(24),
        margin: EdgeInsets.only( left: Get.locale!.languageCode == 'ar' ? item.id == 1 ? 8 : 0 : 0,
            bottom: 8, right: Get.locale!.languageCode == 'en' ? item.id == 1 ? 8 : 0 : 0),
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
            if(item.id != 3) Align(
              alignment: Get.locale!.languageCode == 'ar' ? Alignment.bottomLeft : Alignment.bottomRight,
              child: Container(
                width: 120,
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
