import 'package:alex1/utils/ui_constants.dart';
import 'package:alex1/widgets/alex_app_bar.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: tabItems.length,
      child: Scaffold(
        // appBar: CustomAppBar(),
        appBar: AlexAppBar(),
        body: TabBarView(children: tabItems.map((e) => e.page).toList()),
      ),
    );
  }
}
