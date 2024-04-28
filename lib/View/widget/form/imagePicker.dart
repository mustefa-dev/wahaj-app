import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class FormImagePicker extends StatefulWidget {
  final Function(File) onChange;
  FormImagePicker({super.key, required this.onChange});

  @override
  State<FormImagePicker> createState() => _FormImagePickerState();
}

class _FormImagePickerState extends State<FormImagePicker> {
  final ImagePicker _picker = ImagePicker();
  File? file;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await _picker
            .pickImage(
            source: ImageSource.gallery)
            .then((image) async {
          if (image != null) {
            setState(() {
              file = File(image.path);
              widget.onChange(File(image.path));
            });
          }
        });
      },
      child: Stack(
        children: [
          DottedBorder(
            color: Colors.grey.shade300,
            strokeWidth: 1.2,
            dashPattern: const [12],
            borderType: BorderType.Circle,
            child: Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).cardColor,
                  image: file != null ? DecorationImage(
                      image: FileImage(file!),
                      fit: BoxFit.fill) : null
              ),
              child: file == null ? SvgPicture.asset("assets/svg/profile.svg", width: 56, height: 56,) : const SizedBox(width: 56, height: 56,),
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
