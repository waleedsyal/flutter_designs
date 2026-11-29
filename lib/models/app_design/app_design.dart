import 'package:flutter/material.dart';

class AppDesign {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final String route;
  final List<String> tags;

  const AppDesign({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.route,
    required this.tags,
  });
}
