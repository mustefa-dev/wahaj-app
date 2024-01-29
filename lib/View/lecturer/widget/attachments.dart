import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LecturerAttachmentsWidget extends StatelessWidget {
  const LecturerAttachmentsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(3, (index) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: index == 0 ? Theme.of(context).primaryColor : Theme.of(context).disabledColor),
                    child: SvgPicture.asset(index == 0 ? "assets/svg/checkmark.svg" : "assets/svg/lock.svg"),
                  ),
                  SizedBox(
                    width: 20,
                    height: 31,
                    child: VerticalDivider(
                      width: 10,
                      thickness: 1,
                      color: Theme.of(context).disabledColor,
                    ),
                  )
                ],
              ),
              const SizedBox(
                width: 16,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "المعادلات الكيميائية",
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  Text(
                    "تم تنزیلها من قبل",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              )
            ],
          ),
          Container(
            alignment: Alignment.center,
            padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                    width: 1, color: Theme.of(context).disabledColor)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 3.0),
                  child: SvgPicture.asset(
                    "assets/svg/PDF_badge.svg",
                    width: 18,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  "110 ص",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .copyWith(fontWeight: FontWeight.normal),
                )
              ],
            ),
          )
        ],
      )).toList(),
    );
  }
}
