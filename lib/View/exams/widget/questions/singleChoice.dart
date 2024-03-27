import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class SingleChoiceQuestion extends StatefulWidget {
  const SingleChoiceQuestion({super.key});

  @override
  State<SingleChoiceQuestion> createState() => _SingleChoiceQuestionState();
}

class _SingleChoiceQuestionState extends State<SingleChoiceQuestion> {
  int? answer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("selectCorrectAnswer".tr, textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayMedium),
        Padding(
          padding: const EdgeInsets.only(top: 15.0, bottom: 25),
          child: Text("الأستفهام هو عن شيء ما؟", textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 19
          )),
        ),
        ...List.generate(3, (index) => GestureDetector(
          onTap: () {
            setState(() {
              answer = index;
            });
          },
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 1.6, color: (answer == index) ? Theme.of(context).primaryColor : Theme.of(context).disabledColor)
            ),
            child: Text("OPTION", style: Theme.of(context).textTheme.displaySmall,),
          ),
        )),
      ],
    );
  }
}
