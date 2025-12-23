import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class CustomTabBar extends StatefulWidget {
  final List<String> tabs;
  final List<Widget> children;
  final Function(int)? onTapClicked;
  final double height;
  final List<String>? icons; // Optional icons for each tab
  const CustomTabBar({
    super.key,
    required this.tabs,
    required this.children,
    required this.height,
    this.onTapClicked,
    this.icons,
  });

  @override
  State<CustomTabBar> createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  int _selectedIndex = 0;

  // Default icons for common tabs
  String _getDefaultIcon(String tab) {
    switch (tab.toLowerCase()) {
      case 'lectures':
        return 'assets/svg/play.svg';
      case 'folders':
        return 'assets/svg/archive.svg';
      case 'syllabic':
        return 'assets/svg/book2.svg';
      case 'brief':
        return 'assets/svg/clipboard.svg';
      case 'comments':
        return 'assets/svg/chat.svg';
      case 'attachment':
        return 'assets/svg/archive.svg';
      default:
        return 'assets/svg/clipboard.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLightMode = Theme.of(context).brightness == Brightness.light;

    return Column(
      children: [
        // Tab bar styled like subject selection
        Container(
          width: MediaQuery.of(context).size.width,
          height: 50,
          margin: const EdgeInsets.only(bottom: 15),
          decoration: BoxDecoration(
            color: isLightMode
                ? Theme.of(context).disabledColor
                : Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: widget.tabs.asMap().entries.map((entry) {
                final index = entry.key;
                final tab = entry.value;
                final isSelected = _selectedIndex == index;
                final iconPath = widget.icons != null && widget.icons!.length > index
                    ? widget.icons![index]
                    : _getDefaultIcon(tab);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIndex = index;
                    });
                    if (widget.onTapClicked != null) {
                      widget.onTapClicked!(index);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: isSelected
                          ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                          : Colors.transparent,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          iconPath,
                          width: 15,
                          height: 15,
                          colorFilter: ColorFilter.mode(
                            isSelected
                                ? Theme.of(context).primaryColor
                                : Colors.grey.shade600,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          tab.tr,
                          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            fontWeight: FontWeight.normal,
                            fontSize: 13,
                            color: isSelected
                                ? Theme.of(context).primaryColor
                                : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        // Content area
        SizedBox(
          height: widget.height,
          child: IndexedStack(
            index: _selectedIndex,
            children: widget.children,
          ),
        ),
      ],
    );
  }
}
