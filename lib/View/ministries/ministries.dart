import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/MinisterialQuestionsController.dart';
import 'package:wahaj/View/favorite/widget/savedFolder.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class MinistriesScreen extends StatefulWidget {
  const MinistriesScreen({super.key});

  @override
  State<MinistriesScreen> createState() => _MinistriesScreenState();
}

class _MinistriesScreenState extends State<MinistriesScreen> {
  final MinisterialQuestionsController ministerialQuestionsController = Get.find();
  Future? _future;

  getQuestionsList() async => await ministerialQuestionsController.questions();

  @override
  void initState() {
    _future = getQuestionsList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'ministriesQuestions'),
      ),
      body: FutureBuilder(future: _future, builder: (ctx, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator.adaptive(),);
        } else if(snapshot.hasError) {
          print(snapshot.error);
        return const NoDataErrorException();
        }
        return ministerialQuestionsController.list.isEmpty ? const NoDataErrorException() : SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          child: CustomTabBar(
            height: MediaQuery.of(context).size.height * 0.8,
            tabs: const ["ministriesQuestions", "ministriesQuestionsExamination"],
            children: [
              SavedFolders(list: ministerialQuestionsController.ministries),
              SavedFolders(list: ministerialQuestionsController.checkCenter,)
            ],
          ),
        );
      })
    );
  }
}
