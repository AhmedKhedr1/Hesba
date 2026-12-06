import 'package:flutter/material.dart';

class SettingsItemModel {
  SettingsItemModel({
    required this.imageLight,
    required this.imageDark,
    required this.title,
    required this.onTap,
    this.color,
  });

  final String imageLight, imageDark;
  final String title;
  final VoidCallback onTap;
  Color? color;
}
