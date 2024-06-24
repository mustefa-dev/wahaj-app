import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:wahaj/Controller/UserSessionController.dart';
import 'package:wahaj/View/profile/widget/appbar.dart';
import 'package:wahaj/View/widget/custom/noData.dart';

class SafetyPage extends StatefulWidget {
  const SafetyPage({super.key});

  @override
  State<SafetyPage> createState() => _SafetyPageState();
}

class _SafetyPageState extends State<SafetyPage> {
  final UserSessionController userSessionController = Get.find();
  Future? _future;
  bool loading = false;
  String? selected;

  getUserSession() async => await userSessionController.getSessions();

  @override
  void initState() {
    _future = getUserSession();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(140), // Set this height
          child: SettingProfileAppBar(
            title: "safety",
          )),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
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
                print(snapshot.error);
                return const NoDataErrorException();
              }
              return (userSessionController.list.isEmpty) ? const NoDataErrorException() : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Text(
                      "accountActivities".tr,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    ...userSessionController.list.map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                  width: size.width,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 16, horizontal: 12),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(16),
                                      color: const Color(0xFF099997)
                                          .withOpacity(0.07)),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(
                                                "assets/svg/phone.svg"),
                                            const SizedBox(
                                              width: 8,
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    item.platform,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall,
                                                  ),
                                                  Text(
                                                    item.device,
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Text(
                                          item.location,
                                          textAlign: TextAlign.center,
                                          maxLines: 2,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall,
                                        ),
                                      ),
                                    ],
                                  )),
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            (loading && selected == item.id) ? const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10.0),
                              child: Center(child: CircularProgressIndicator.adaptive(),),
                            ) : GestureDetector(
                              onTap: () async {
                                setState(() {
                                  loading = true;
                                  selected = item.id;
                                });

                                await userSessionController.delete(item.id).then((value) {
                                }).catchError((error) {
                                }).whenComplete(() {
                                  setState(() {
                                    loading = false;
                                  });
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .error
                                        .withOpacity(0.07),
                                    borderRadius:
                                    BorderRadius.circular(16)),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: [
                                    SvgPicture.asset(
                                        "assets/svg/delete.svg", width: 20,),
                                    Text(
                                      "delete".tr,
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    )),
                    const SizedBox(
                      height: 30,
                    ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context, rootNavigator: true)
                          .pushNamed("/updatePassword");
                    },
                    child: Container(
                      width: size.width,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 14),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(36),
                          border: Border.all(
                              width: 1,
                              color: Theme.of(context).disabledColor)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset("assets/svg/key.svg"),
                          const SizedBox(
                            width: 8,
                          ),
                          Text(
                            "changePassword".tr,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
      ),
    );
  }
}
