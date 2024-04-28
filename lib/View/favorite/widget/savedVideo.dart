import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SavedVideos extends StatelessWidget {
  const SavedVideos({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
          3,
              (index) => Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(
                  vertical: 14, horizontal: 12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                  border: Border.all(
                      width: 1, color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(24)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 40,
                        width: 40,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                width: 1,
                                color:
                                Theme.of(context).disabledColor)),
                        child: SvgPicture.asset("assets/svg/play.svg"),
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            "المعادلات الكيميائية",
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall,
                          ),
                          Text(
                            "تم تنزیلها من قبل",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall,
                          ),
                        ],
                      )
                    ],
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            width: 1,
                            color:
                            Theme.of(context).disabledColor)),
                    child: SvgPicture.asset(
                      "assets/svg/saved.svg",
                      width: 18,
                      color: Theme.of(context).primaryColor,
                    ),
                  )
                ],
              ))),
    );
  }
}
