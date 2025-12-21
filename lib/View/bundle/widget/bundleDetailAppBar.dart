import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/widget/custom/image.dart';

class BundleDetailAppBar extends StatelessWidget {
  final String name;
  final String subject;
  final String stage;
  final String? image;

  const BundleDetailAppBar({
    super.key,
    required this.name,
    required this.subject,
    required this.stage,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 0,
          child: Container(
            height: size.width > 415 ? 170 : 140,
            width: size.width,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: const BoxDecoration(
              color: Color(0xFF0A9997),
              image: DecorationImage(
                image: AssetImage("assets/images/teacher_bg.png"),
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
            ),
            child: SafeArea(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (Navigator.canPop(context)) {
                        Navigator.pop(context);
                      }
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color.fromRGBO(255, 255, 255, 0.15),
                        border: Border.all(
                          width: 1,
                          color: Theme.of(context).disabledColor,
                        ),
                      ),
                      child: Transform.flip(
                        flipX: (Get.locale!.languageCode == "en"),
                        child: SvgPicture.asset("assets/svg/arrow2.svg"),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      name,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                  const SizedBox(width: 44),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          left: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: (size.width / 2) - 100,
                  child: Row(
                    children: [
                      SvgPicture.asset("assets/svg/stage.svg"),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "stage".tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium!
                                  .copyWith(fontSize: 12),
                            ),
                            Text(
                              stage,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall!
                                  .copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 110,
                  height: 110,
                  padding: const EdgeInsets.all(5),
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF559467),
                    border: Border.all(
                      width: 4,
                      color: Theme.of(context).cardColor,
                    ),
                    image: (image == null)
                        ? const DecorationImage(
                            image: AssetImage("assets/images/teacher.png"),
                          )
                        : null,
                  ),
                  child: (image != null)
                      ? ImageWidget(
                          width: 106,
                          height: 106,
                          image: image!,
                          fit: BoxFit.cover,
                          alignment: Alignment.centerLeft,
                          shape: BoxShape.circle,
                        )
                      : const SizedBox(),
                ),
                SizedBox(
                  width: (size.width / 2) - 100,
                  child: Row(
                    children: [
                      SvgPicture.asset("assets/svg/eye2.svg"),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "subject".tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium!
                                  .copyWith(fontSize: 12),
                            ),
                            Text(
                              subject,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall!
                                  .copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
