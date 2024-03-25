import 'package:flutter/material.dart';

class QuestionContainer extends StatelessWidget {
  const QuestionContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            color:
            Theme.of(context).primaryColor,
            shape: BoxShape.circle),
        child: const Icon(
          Icons.question_mark,
          color: Colors.white,
          size: 15,
        ));
  }
}
