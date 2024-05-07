import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class AnswerNumber extends StatelessWidget {
  final Color color;
  final String number;
  final String type;
  const AnswerNumber({super.key, required this.color, required this.type, required this.number});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Container(
                width: 35,
                height: 35,
                padding: const EdgeInsets.all(6),
                margin: const EdgeInsets.symmetric(
                    vertical: 12, horizontal: 10),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.15)),
                child: Container(
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color),
                )),
            Text(number,
                style:
                Theme.of(context).textTheme.labelLarge),
          ],
        ),
        Text(
          type.tr,
          style: Theme.of(context)
              .textTheme
              .bodySmall!
              .copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
