import 'package:flutter/material.dart';

class ChallengeModal {
  final int id;
  final String title;
  final String description;
  final Color color;
  final String routes;

  ChallengeModal({
    required this.title,
    required this.id,
    required this.description,
    required this.color,
    required this.routes
});
}