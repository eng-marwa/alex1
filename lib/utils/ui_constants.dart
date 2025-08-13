import 'package:alex1/pages/page1.dart';
import 'package:alex1/pages/page2.dart';
import 'package:alex1/pages/page3.dart';
import 'package:alex1/ui_model/app_bar_button.dart';
import 'package:alex1/ui_model/tab_item.dart';
import 'package:alex1/widgets/app_bar_buttons.dart';
import 'package:flutter/material.dart';

List<TabItem> tabItems = [
  TabItem(title: 'Group', icon: Icons.group, page: Page1()),
  TabItem(title: 'Gallery', icon: Icons.browse_gallery, page: Page2()),
  TabItem(title: 'Chat', icon: Icons.chat, page: Page3()),
];

List<AppBarButton> appBarButtons = [
  AppBarButton(icon: Icons.search, onPressed: () {}),
  AppBarButton(icon: Icons.notifications, onPressed: () {}),
];
