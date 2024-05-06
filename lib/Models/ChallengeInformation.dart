import 'package:flutter/material.dart';
import 'package:wahaj/Models/enum.dart';

class ChallengeModal {
  final int id;
  final String title;
  final String description;
  final Color color;
  final ChallengeTypes type;

  ChallengeModal({
    required this.title,
    required this.id,
    required this.description,
    required this.color,
    required this.type
});
}