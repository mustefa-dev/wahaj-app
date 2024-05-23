import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/IBStoryController.dart';
import 'package:wahaj/View/widget/button/primaryButton.dart';
import 'package:wahaj/View/widget/custom/appbar.dart';

class StoriesDetails extends StatefulWidget {
  final String id;
  const StoriesDetails({super.key, required this.id});

  @override
  State<StoriesDetails> createState() => _StoriesDetailsState();
}

class _StoriesDetailsState extends State<StoriesDetails> {
  final IBStoryController ibStoryController = Get.find();
  Future? _future;
  int answer = 0;

  getQuestionList() async => ibStoryController.startExam(widget.id);

  @override
  void initState() {
    _future = getQuestionList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: CustomAppBar(title: 'storiesChallenge'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 14),
        child: FutureBuilder(
            future: _future,
            builder: (ctx, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.0),
                    child: CircularProgressIndicator.adaptive(),
                  ),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Text(
                    snapshot.error.toString(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                );
              }
              return SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: 500,
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Positioned(
                              top: 0,
                              child: Container(
                                width: size.width,
                                height: 350,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    image: DecorationImage(
                                        image: NetworkImage(
                                            ibStoryController.exam!.image),
                                        fit: BoxFit.fill)),
                              ),
                            ),
                            Positioned(
                              top: 300,
                              right: 15,
                              left: 15,
                              child: Container(
                                height: 200,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 16),
                                decoration: BoxDecoration(
                                    color: Theme.of(context).cardColor,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                        width: 1, color: Colors.grey.shade300)),
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        ibStoryController.exam!.title,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium,
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      Text(
                                        ibStoryController.exam!.body,
                                        style: Theme.of(context)
                                            .textTheme
                                            .displayMedium!
                                            .copyWith(fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 75.0),
                        child: PrimaryButton(
                            title: "startChallenge",
                            onTapFun: () {
                              Navigator.of(context, rootNavigator: true)
                                  .pushNamed("/challengeQuestions");
                            }),
                      )
                    ]),
              );
            }),
      ),
    );
  }
}
