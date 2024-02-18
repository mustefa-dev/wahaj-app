import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wahaj/View/profile/pages/widget/appbar.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  List<String> list = ["autoOption", "HDOption", "dataOption"];
  String? WIFIOption = "autoOption";
  String? dataOption = "autoOption";

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).cardColor,
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(140), // Set this height
          child: SettingProfileAppBar(title: "videoSetting",)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("WIFISetting".tr, style: Theme.of(context).textTheme.displaySmall,),
            const SizedBox(height: 15,),
            ...List.generate(list.length, (index) => Container(
              width: size.width,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xFF099997).withOpacity(0.07)
              ),
              child: Row(
                children: [
                  Radio(
                    value: list[index],
                    activeColor: Theme.of(context).primaryColor,
                    groupValue: WIFIOption,
                    onChanged: (String? value) {
                      setState(() {
                        WIFIOption = value;
                      });
                    },
                  ),
                  Text(list[index].tr, style: Theme.of(context).textTheme.displaySmall,)
                ],
              ),
            )),
            const SizedBox(height: 30,),
            Text("dataSetting".tr, style: Theme.of(context).textTheme.displaySmall,),
            const SizedBox(height: 15,),
            ...List.generate(list.length, (index) => Container(
              width: size.width,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color(0xFF099997).withOpacity(0.07)
              ),
              child: Row(
                children: [
                  Radio(
                    value: list[index],
                    activeColor: Theme.of(context).primaryColor,
                    groupValue: dataOption,
                    onChanged: (String? value) {
                      setState(() {
                        dataOption = value;
                      });
                    },
                  ),
                  Text(list[index].tr, style: Theme.of(context).textTheme.displaySmall,)
                ],
              ),
            )),

            Text("videoSettingHint".tr, style: Theme.of(context).textTheme.bodySmall,)
          ]
        ),
      ),
    );
  }
}
