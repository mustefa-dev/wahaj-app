import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/payment/widget/question.dart';
import 'package:wahaj/Models/PaymentMethod.dart';

class Method extends StatelessWidget {
  final PaymentMethod method;
  final bool match;
  const Method({super.key, required this.method, required this.match});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              width: 2,
              color: match
                  ? Theme.of(context).primaryColor
                  : Colors.grey.shade200),
          color: match
              ? const Color(0xFF099997).withOpacity(0.07)
              : Colors.transparent),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        width: 1,
                        color: match
                            ? Theme.of(context).colorScheme.secondary
                            : Colors.grey.shade200),
                  ),
                  child: SvgPicture.asset(
                    method.icon,
                    width: 20,
                    height: 20,
                  )),
              const SizedBox(
                width: 12,
              ),
              Text(
                method.title.tr,
                style: Theme.of(context).textTheme.displaySmall,
              ),
            ],
          ),
          if (method.id == 0) const QuestionContainer()
          else Row(children: [
            SvgPicture.asset("assets/svg/hourglass.svg"),
            Text('comingSoon'.tr, style: Theme.of(context).textTheme.headlineSmall,)
          ],)
        ],
      ),
    );
  }
}
