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
      height: size.width > 415 ? 140 : 120,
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
                    color: const Color.fromRGBO(255, 255, 255, 0.15),
                    border: Border.all(
                        width: 0.7,
                        color: Theme.of(context).disabledColor)),
                child: Transform.flip(flipX: (Get.locale!.languageCode == "en"), child: SvgPicture.asset("assets/svg/arrow2.svg")),
              ),
            ) : const SizedBox(width: 44,),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: size.width > 415 ? 5 : 10.0, right: 8, left: 8),
                child: Text(
                  title.tr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(fontSize: 18),
                ),
              ),
            ),
            trailing != null ? trailing! : const SizedBox(width: 44,)
          ],
        ),
      ),
    );
  }
}
