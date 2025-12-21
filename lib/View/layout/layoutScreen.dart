import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:wahaj/View/bag/bagScreen.dart';
import 'package:wahaj/View/exams/examScreen.dart';
import 'package:wahaj/View/home/home.dart';
import 'package:wahaj/View/information/challenges.dart';
import 'package:wahaj/View/profile/profileScreen.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  PersistentTabController controller = PersistentTabController(initialIndex: 0);
  List<dynamic> list = [
    {
      "icon": "home",
      "title": "home",
    },
    {
      "icon": "work",
      "title": "bag",
    },
    {
      "icon": "test",
      "title": "exam",
    },
    {
      "icon": "book",
      "title": "information",
    },
    {
      "icon": "user",
      "title": "profile",
    }
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return list.isEmpty
        ? const Center(child: CircularProgressIndicator.adaptive())
        : PersistentTabView(
            controller: controller,
            backgroundColor: Theme.of(context).cardColor,
            navBarHeight: 80,
            tabs: [
              PersistentTabConfig(
                screen: const HomePage(),
                item: ItemConfig(
                  icon: SvgPicture.asset(
                    'assets/svg/home.svg',
                    colorFilter: ColorFilter.mode(
                      controller.index == 0 ? Theme.of(context).primaryColor : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: "home".tr,
                  activeForegroundColor: Theme.of(context).primaryColor,
                ),
              ),
              PersistentTabConfig(
                screen: const ChallengesScreen(),
                item: ItemConfig(
                  icon: SvgPicture.asset(
                    'assets/svg/work.svg',
                    colorFilter: ColorFilter.mode(
                      controller.index == 1 ? Theme.of(context).primaryColor : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: "bag".tr,
                  activeForegroundColor: Theme.of(context).primaryColor,
                ),
              ),
              PersistentTabConfig(
                screen: const ExamsScreen(),
                item: ItemConfig(
                  icon: SvgPicture.asset(
                    'assets/svg/test.svg',
                    colorFilter: ColorFilter.mode(
                      controller.index == 2 ? Theme.of(context).primaryColor : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: "exam".tr,
                  activeForegroundColor: Theme.of(context).primaryColor,
                ),
              ),
              PersistentTabConfig(
                screen: const BagScreen(),
                item: ItemConfig(
                  icon: SvgPicture.asset(
                    'assets/svg/book.svg',
                    colorFilter: ColorFilter.mode(
                      controller.index == 3 ? Theme.of(context).primaryColor : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: "information".tr,
                  activeForegroundColor: Theme.of(context).primaryColor,
                ),
              ),
              PersistentTabConfig(
                screen: const ProfileScreen(),
                item: ItemConfig(
                  icon: SvgPicture.asset(
                    'assets/svg/user.svg',
                    colorFilter: ColorFilter.mode(
                      controller.index == 4 ? Theme.of(context).primaryColor : Colors.grey,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: "profile".tr,
                  activeForegroundColor: Theme.of(context).primaryColor,
                ),
              ),
            ],
            navBarBuilder: (navBarConfig) => Style3BottomNavBar(
              navBarConfig: navBarConfig,
              navBarDecoration: NavBarDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                color: Theme.of(context).cardColor,
              ),
            ),
            onTabChanged: (index) {
              if (!mounted) return;
              setState(() {});
            },
            handleAndroidBackButtonPress: true,
            resizeToAvoidBottomInset: true,
            stateManagement: true,
            hideNavigationBar: false,
            popAllScreensOnTapOfSelectedTab: true,
            screenTransitionAnimation: const ScreenTransitionAnimation(
              curve: Curves.ease,
              duration: Duration(milliseconds: 200),
            ),
          );
  }
}
