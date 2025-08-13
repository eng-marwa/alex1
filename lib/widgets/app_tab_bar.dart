import 'package:alex1/utils/ui_constants.dart';
import 'package:flutter/material.dart';

class AppTabBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      tabs: tabItems
          .map((e) => Tab(icon: Icon(e.icon), text: e.title))
          .toList(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(50.0);
}
