import 'package:flutter/material.dart';

class TabItem{
  final String title;
  final IconData icon;
  final Widget page;

  TabItem({
    required this.title,
    required this.icon,
    required this.page,
  });
}