import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class SingleChoiceQuestion extends StatefulWidget {
  final Question question;
  final VoidCallback updated;
  const SingleChoiceQuestion({super.key, required this.question, required this.updated});

  @override
  State<SingleChoiceQuestion> createState() => _SingleChoiceQuestionState();
}

class _SingleChoiceQuestionState extends State<SingleChoiceQuestion> {
  final StudentExamController studentExamController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 50),
          child: Text(widget.question.question, textAlign: TextAlign.start, style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 19
          )),
        ),
        if(widget.question.choices.isEmpty) const NoDataErrorException()
        else ...widget.question.choices.map((option) => GestureDetector(
          onTap: () {
            if(studentExamController.answer != null) return;

            setState(() {
              studentExamController.answer = option.choice;
              studentExamController.choiceID = option.id;
            });

            widget.updated();
          },
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 1.6, color: (studentExamController.answer == option.choice) ? ( (studentExamController.answer == widget.question.answer) ? Theme.of(context).primaryColor : Theme.of(context).colorScheme.error ) : Theme.of(context).disabledColor)
            ),
            child: Text(option.choice, style: Theme.of(context).textTheme.displaySmall,),
          ),
        )),

      ],
    );
  }
}
