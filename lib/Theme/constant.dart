import 'package:flutter/material.dart';

// Implement The theme constant which will be used in multiple widget
const String fontFamily = "Al-Jazeera-Arabic";
const EdgeInsets primaryPadding = EdgeInsets.symmetric(vertical: 16, horizontal: 24);
const EdgeInsets buttonPadding = EdgeInsets.symmetric(vertical: 14, horizontal: 12);
const EdgeInsets formFieldPadding = EdgeInsets.symmetric(vertical: 4, horizontal: 16);
const EdgeInsets pageContentPadding = EdgeInsets.symmetric(vertical: 56, horizontal: 16);
BoxShadow kBoxShadow = BoxShadow(
    color: Colors.black.withOpacity(0.25),
    blurRadius: 15.0,
    offset: const Offset(0.0, 0.75));

const TextStyle kCustomWhiteStyle1 = TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w500);
TextStyle kCustomWhiteStyle2 = TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.70), fontWeight: FontWeight.w500);
