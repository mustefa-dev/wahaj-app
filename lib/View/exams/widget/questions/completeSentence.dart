import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class CompleteSentenceQuestion extends StatefulWidget {
  const CompleteSentenceQuestion({super.key});

  @override
  State<CompleteSentenceQuestion> createState() => _MultiChoiceQuestionState();
}

class _MultiChoiceQuestionState extends State<CompleteSentenceQuestion> {
  int? answer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("fillBlank".tr, textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayMedium),
        const SizedBox(height: 15,),
        Row(
          children: [
            Text("الأستفهام هو", style: Theme.of(context).textTheme.displaySmall!.copyWith(fontSize: 18),),
            Container(
              width: 100,
              height: 25,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(width: 1, color: Theme.of(context).primaryColor)
              ),
            ),
            Text("عن شيء ما", style: Theme.of(context).textTheme.displaySmall!.copyWith(fontSize: 18),),
          ],
        ),
        const SizedBox(height: 25,),
        ... List.generate(
            3,
                (index) => GestureDetector(
              onTap: () {
                setState(() {
                  answer = index;
                });
              },
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                    vertical: 10, horizontal: 14),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        width: 1.6,
                        color: answer == index
                            ? Colors.grey.shade600
                            : Theme.of(context).disabledColor)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              width: 1,
                              color: answer == index
                                  ? Colors.grey.shade600
                                  : Theme.of(context).disabledColor)),
                      child: answer == index ? Container(
                        width: 17,
                        height: 17,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: answer == index
                                ? Colors.grey.shade600
                                : Theme.of(context).disabledColor
                        ),
                        child: const SizedBox(),
                      ) : null,
                    ),
                    Text(
                      "OPTION",
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox()
                  ],
                ),
              ),
            ))
      ],
    );
  }
}
