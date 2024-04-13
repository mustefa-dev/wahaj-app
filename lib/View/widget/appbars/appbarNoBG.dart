import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CustomAppBarWithNoBackground extends StatelessWidget {
  final String title;
  const CustomAppBarWithNoBackground({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      height: 180,
      width: size.width,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor
      ),
      child: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            (Navigator.canPop(context)) ? GestureDetector(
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
                    color: Colors.transparent,
                    border: Border.all(
                        width: 0.7,
                        color: Theme.of(context).cardColor)),
                child: Transform.flip(flipX: (Get.locale!.languageCode == "en"), child: SvgPicture.asset("assets/svg/arrow2.svg")),
              ),
            ) : const SizedBox(),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                title.tr,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            const SizedBox()
          ],
        ),
      ),
    );
  }
}
