import 'package:alex1/utils/ui_constants.dart';
import 'package:alex1/widgets/app_tab_bar.dart';
import 'package:flutter/material.dart';

class AlexAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AlexAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue[100],
      title: Text(
        'First App',
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w600,
          fontStyle: FontStyle.italic,
          decoration: TextDecoration.underline,
          decorationStyle: TextDecorationStyle.dashed,
        ),
      ),
      centerTitle: true,
      leading: Icon(Icons.api, color: Colors.indigo, size: 30),
      leadingWidth: 80,
      actions: appBarButtons
          .map((e) => IconButton(onPressed: e.onPressed, icon: Icon(e.icon)))
          .toList(),
      bottom: AppTabBar(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 50);
}
