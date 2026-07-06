import 'package:flutter/material.dart';

class Hobby {
  Hobby({
    required this.name,
    required this.icon,
    required this.color,
    this.streak = 0,
  });

  final String name;
  final IconData icon;
  final Color color;
  int streak;
}
