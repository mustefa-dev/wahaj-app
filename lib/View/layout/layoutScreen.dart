import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:persistent_bottom_nav_bar/persistent_tab_view.dart';
import 'package:wahaj/View/bag/bagScreen.dart';
import 'package:wahaj/View/exams/examScreen.dart';
import 'package:wahaj/View/home/home.dart';
import 'package:wahaj/View/information/informationScreen.dart';
import 'package:wahaj/View/layout/widget/appbar.dart';
import 'package:wahaj/View/profile/profileScreen.dart';
import 'package:wahaj/l10n/app_localizations.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  PersistentTabController controller = PersistentTabController(initialIndex: 0);
  List<dynamic> list = [];

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        list = [
          {
            "icon": "home",
            "title": AppLocalizations.of(context)!.home,
          }, {
            "icon": "book",
            "title": AppLocalizations.of(context)!.information,
          }, {
            "icon": "test",
            "title": AppLocalizations.of(context)!.exam,
          }, {
            "icon": "work",
            "title": AppLocalizations.of(context)!.bag,
          }, {
            "icon": "user",
            "title": AppLocalizations.of(context)!.profile,
          }
        ];
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(size.width, 330),
        child: const LayoutHeaderWidget(),
      ),
      body: list.isEmpty ? const Center(child: CircularProgressIndicator.adaptive()) : PersistentTabView(context,
          controller: controller,
          backgroundColor: Theme.of(context).cardColor,
          padding: const NavBarPadding.only(bottom: 20),
          navBarHeight: 80,
          screens: const [
            HomePage(),
            InformationScreen(),
            ExamsScreen(),
            BagScreen(),
            ProfileScreen(),
          ],
          items: list.map((e) => PersistentBottomNavBarItem(
            icon: SvgPicture.asset(
              'assets/svg/${e['icon']}.svg',
              color: controller.index == list.indexOf(e) ? Theme.of(context).primaryColor : null,
            ),
            title: e['title'],
            activeColorPrimary: Theme.of(context).primaryColor,
          ),).toList(),
          confineInSafeArea: false, bottomScreenMargin: 0, onItemSelected: (v) {
        if (!mounted) return;
        setState(() {});
      },
          handleAndroidBackButtonPress: true,
          resizeToAvoidBottomInset: true,
          stateManagement: true,
          hideNavigationBarWhenKeyboardShows: true,
          popAllScreensOnTapAnyTabs: true,
          popAllScreensOnTapOfSelectedTab: true,
          decoration: NavBarDecoration(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            colorBehindNavBar: Theme.of(context).scaffoldBackgroundColor,
          ),
          popActionScreens: PopActionScreensType.all,
          itemAnimationProperties: const ItemAnimationProperties(
            duration: Duration(milliseconds: 200),
            curve: Curves.ease,
          ),
          screenTransitionAnimation: const ScreenTransitionAnimation(
            animateTabTransition: true,
            curve: Curves.ease,
            duration: Duration(milliseconds: 200),
          ),
          navBarStyle: NavBarStyle.style3),
    );
  }
}
