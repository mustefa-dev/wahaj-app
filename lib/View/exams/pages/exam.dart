import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class ExamQuestions extends StatefulWidget {
  const ExamQuestions({super.key});

  @override
  State<ExamQuestions> createState() => _ExamQuestionsState();
}

class _ExamQuestionsState extends State<ExamQuestions> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'ست مريم محمد',),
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
                    "الفصل الاول : التكامل والتفاضل",
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 10,),
                  Text(
                    "10 اسئلة",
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
                            if(index != 3) const Divider(
                              color: Colors.grey,
                              thickness: 0.3,
                              height: 0,
                            )
                          ],
                        ))
                    ),
                  ),
                ],
              ),
              PrimaryButton(title: "examStart", onTapFun: () {})
            ],
          ),
        ),
      ),
    );
  }
}
