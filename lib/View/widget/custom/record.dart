import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/internacionalization.dart';

class TabRecord extends StatelessWidget {
  final String title;
  final String description;
  final List<Widget> children;
  final bool? initiallyExpanded;
  final Widget? icon;
  final Widget? leading;
  final VoidCallback? onPressed;
  final bool? subscribed;
  final bool? checkEnable;
  const TabRecord({super.key, required this.title, required this.description, required this.children, this.icon, this.leading, this.onPressed, this.initiallyExpanded, this.subscribed, this.checkEnable});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: ExpansionTile(
        shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.grey.shade300, width: 1),
            borderRadius: const BorderRadius.all(Radius.circular(20))),
        collapsedShape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.grey.shade300, width: 0.5),
            borderRadius: const BorderRadius.all(Radius.circular(20))),
        trailing: icon ?? (children.isEmpty ? null : SvgPicture.asset("assets/svg/arrow3.svg")),
        enabled: checkEnable != null ? (children.isNotEmpty) : true,
        iconColor: Theme.of(context).disabledColor,
        collapsedIconColor: Theme.of(context).disabledColor,
        initiallyExpanded: initiallyExpanded ?? false,
        childrenPadding: const EdgeInsets.symmetric(
            vertical: 16, horizontal: 12),
        onExpansionChanged: (v) {
          if(onPressed != null) {
            onPressed!();
          }
        },
        leading: leading ?? Container(
          width: 35,
          height: 35,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 1.2, color: subscribed == false ? Theme.of(context).disabledColor : Theme.of(context).primaryColor)
          ),
          child: SvgPicture.asset(
            "assets/svg/${subscribed == false ? 'lock' : 'play'}.svg",
            width: 20,
            height: 20,
          ),
        ),
        title: Text(
          title.tr,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        subtitle: Text(
          description.tr,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        children: children,
      ),
    );
  }
}
