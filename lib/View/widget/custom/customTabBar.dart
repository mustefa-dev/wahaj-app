import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class CustomTabBar extends StatefulWidget {
  final List<String> tabs;
  final List<Widget> children;
  final Function(int)? onTapClicked;
  const CustomTabBar({super.key, required this.tabs, required this.children, this.onTapClicked});

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    _tabController = TabController(length: widget.tabs.length, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Theme.of(context).disabledColor.withOpacity(0.7)),
          child: TabBar(
            controller: _tabController,
            labelPadding: EdgeInsets.zero,
            padding: const EdgeInsets.symmetric(
                vertical: 5, horizontal: 5),
            indicatorWeight: 0,
            dividerHeight: 0,
            indicatorSize: TabBarIndicatorSize.tab,
            indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  16.0,
                ),
                color: Theme.of(context).cardColor,),
            labelStyle: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(
                fontWeight: FontWeight.normal, fontSize: 13),
            unselectedLabelStyle:
            Theme.of(context).textTheme.labelMedium!.copyWith(
              fontWeight: FontWeight.normal,
              fontSize: 13,
            ),
            tabs: widget.tabs
                .map(
                  (e) => GestureDetector(
                    onTap: () {
                      if(widget.onTapClicked != null) {
                        widget.onTapClicked!(widget.tabs.indexOf(e));
                      }
                    },
                    child: Tab(
                                    text: e.tr,
                                  ),
                  ),
            )
                .toList(),
          ),
        ),
        SizedBox(
          height: double.maxFinite,
          child: TabBarView(
            controller: _tabController,
            children: widget.children,
          ),
        ),
      ],
    );
  }
}
