import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return             Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Group Page',
            style: TextStyle(fontSize: 30, color: Colors.blue),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
