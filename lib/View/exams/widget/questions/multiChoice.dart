import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class MultiChoiceQuestion extends StatefulWidget {
  const MultiChoiceQuestion({super.key});

  @override
  State<MultiChoiceQuestion> createState() => _MultiChoiceQuestionState();
}

class _MultiChoiceQuestionState extends State<MultiChoiceQuestion> {
  List<int> answers = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("selectCorrectAnswers".tr, textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayMedium),
        Padding(
          padding: const EdgeInsets.only(top: 15.0, bottom: 25),
          child: Text("الأستفهام هو عن شيء ما؟", textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontSize: 19
          )),
        ),
       ...List.generate(
           3,
               (index) => GestureDetector(
             onTap: () {
               setState(() {
                 answers.add(index);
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
                       color: answers.contains(index)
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
                             color: answers.contains(index)
                                 ? Colors.grey.shade600
                                 : Theme.of(context).disabledColor)),
                     child: answers.contains(index) ? Container(
                       width: 17,
                       height: 17,
                       decoration: BoxDecoration(
                           shape: BoxShape.circle,
                           color: answers.contains(index)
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
           )),
      ],
    );
  }
}
