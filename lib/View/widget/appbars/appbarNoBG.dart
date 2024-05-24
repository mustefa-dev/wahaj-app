import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CustomAppBarWithNoBackground extends StatelessWidget {
  final String title;
  final Widget? trailing;
  const CustomAppBarWithNoBackground({super.key, required this.title, this.trailing});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      height: size.width > 576 ? 140 : 100,
      width: size.width,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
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
            ) : const SizedBox(width: 80,),
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                title.tr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            trailing != null ? trailing! : const SizedBox()
          ],
        ),
      ),
    );
  }
}
