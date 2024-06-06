import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/StudentExamController.dart';
import 'package:wahaj/Models/Exam.dart';
import 'package:wahaj/View/exams/pages/questions.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class ExamNotes extends StatefulWidget {
  final Exam exam;
  const ExamNotes({super.key, required this.exam});

  @override
  State<ExamNotes> createState() => _ExamNotesState();
}

class _ExamNotesState extends State<ExamNotes> {
  String? message;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'examStart',),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Get.locale!.languageCode == 'ar' ? widget.exam.nameAR : widget.exam.nameEN,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 10,),
                  Text(
                    "${widget.exam.questionCount} ${"question".tr}",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: const Color(0xFF099997).withOpacity(0.07)
                    ),
                    child: Column(
                        children: List.generate(4, (index) => Column(
                          children: [
                            ListTile(
                              title: Text("examNote${index + 1}".tr),
                              contentPadding: EdgeInsets.zero,

                              leading: Container(
                                width: 12, height: 12, decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFF099997)
                              ),
                              ),),
                            if(index != 3) Divider(
                              color: Colors.grey.shade300,
                              thickness: 0.3,
                              height: 0,
                            )
                          ],
                        ))
                    ),
                  ),
                ],
              ),
             Column(
               children: [
                 if (message != null)
                   Padding(
                     padding: const EdgeInsets.only(bottom: 15.0),
                     child: Text(
                       message!.tr,
                       maxLines: 2,
                       overflow: TextOverflow.ellipsis,
                       textAlign: TextAlign.center,
                       style: Theme.of(context).textTheme.labelSmall,
                     ),
                   ),
                 loading ? const Center(child: CircularProgressIndicator.adaptive(),) : PrimaryButton(title: "examStart", onTapFun: () async {
                   final StudentExamController studentExamController = Get.find();

                   setState(() {
                     loading = true;
                   });

                   await studentExamController.startExam(widget.exam.id).then((value) {
                     if(studentExamController.studentExam != null) {
                       Navigator.push(context, MaterialPageRoute(builder: (builder) => ExamQuestions(exam: widget.exam)));
                     } else {
                       setState(() {
                         message = 'Question has not completely added to the selected exam';
                       });
                     }
                   }).catchError((e) {
                     setState(() {
                       message = e;
                     });
                   }).whenComplete(() {
                     setState(() {
                       loading = false;
                     });
                   });
                 })
               ],
             )
            ],
          ),
        ),
      ),
    );
  }
}
