import 'package:flutter/material.dart';

class AppBarButton{
  final IconData icon;
  final VoidCallback onPressed;

  AppBarButton({
    required this.icon,
    required this.onPressed,
  });
}