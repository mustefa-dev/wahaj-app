import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Models/ExamChoice.dart';

class SingleChoiceQuestion extends StatefulWidget {
  final int index;
  final Function(bool) update;
  const SingleChoiceQuestion({super.key, required this.update, required this.index});

  @override
  State<SingleChoiceQuestion> createState() => _SingleChoiceQuestionState();
}

class _SingleChoiceQuestionState extends State<SingleChoiceQuestion> {
  final StudentExamController studentExamController = Get.find();
  ExamChoice? answer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 50),
          child: Text(studentExamController.studentExam!.questions.multiChoice[widget.index].question, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displayMedium!.copyWith(
            fontSize: 19
          )),
        ),
        ...studentExamController.studentExam!.questions.multiChoice[widget.index].choices.map((option) => GestureDetector(
          onTap: () async {
            if(answer != null) return;

            setState(() {
              answer = option;
              studentExamController.result.add({
                "exam_question_id": studentExamController.studentExam!.questions.multiChoice[widget.index].id,
                "choice_id": answer!.id,
              });
            });

            if(widget.index < studentExamController.studentExam!.questions.multiChoice.length) {
              await Future.delayed(const Duration(seconds: 1));
              widget.update(answer!.isTrue == "1");

              setState(() {
                answer = null;
              });
            }

          },
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 1.6, color: (answer == option) ? ( (answer!.isTrue == "1") ? Theme.of(context).primaryColor : Theme.of(context).colorScheme.error ) : Theme.of(context).disabledColor)
            ),
            child: Text(option.answer, textAlign: TextAlign.center, style: Theme.of(context).textTheme.displaySmall,),
          ),
        )),

      ],
    );
  }
}


