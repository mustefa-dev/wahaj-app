import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class FormImagePicker extends StatefulWidget {
  const FormImagePicker({super.key});

  @override
  State<FormImagePicker> createState() => _FormImagePickerState();
}

class _FormImagePickerState extends State<FormImagePicker> {
  final ImagePicker _picker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () async {
        await _picker
            .pickImage(
            source: ImageSource.gallery)
            .then((image) async {
          if (image != null) {
          }
        });
      },
      child: Stack(
        children: [
          DottedBorder(
            color: Colors.grey.shade400,
            strokeWidth: 1.2,
            dashPattern: const [12],

            borderType: BorderType.Circle,
            // padding: const EdgeInsets.all(6),
            child: Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).cardColor
              ),
              child: SvgPicture.asset("assets/svg/profile.svg", width: 56, height: 56,),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).primaryColorLight,
                border: Border.all(width: 2, color: Theme.of(context).cardColor)
              ),
              child: SvgPicture.asset("assets/svg/camera.svg", width: 32, height: 32,),
            ),
          )
        ],
      ),
    );
  }

}
