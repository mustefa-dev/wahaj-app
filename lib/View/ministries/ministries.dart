import 'package:flutter/material.dart';
import 'package:wahaj/View/favorite/widget/savedFolder.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';
import 'package:wahaj/View/widget/custom/customTabBar.dart';

class MinistriesScreen extends StatelessWidget {
  const MinistriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: CustomAppBar(title: 'ministriesQuestions'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: CustomTabBar(
          tabs: ["ministriesQuestions", "ministriesQuestionsExamination"],
          children: [
            SavedFolders(),
            SavedFolders()
          ],
        ),
      ),
    );
  }
}
