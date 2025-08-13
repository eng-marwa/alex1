import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            width: MediaQuery.of(context).size.width - 50,
            height: MediaQuery.of(context).size.height - 100,
            // margin: EdgeInsets.fromLTRB(10, 20, 30, 40),
            alignment: Alignment.center,
            child: Text('Hello FLutter'),
            decoration: BoxDecoration(
              color: Colors.red,
              gradient: LinearGradient(
                colors: [Color(0xFF654ea3), Color(0xFFeaafc8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.4, 0.7],
              ),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50),
                bottomRight: Radius.circular(50),
              ),
              // border: BoxBorder.all(color: Colors.black, width: 0.5),
              image: DecorationImage(
                image: NetworkImage(
                  'https://www.verdissimo.com/wp-content/uploads/2023/08/Verdissimo_flores_bonitas_CONT_09.jpg',
                ),
                fit: BoxFit.cover,
                opacity: 0.3,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.indigo[500]!,
                  blurStyle: BlurStyle.normal,
                  blurRadius: 30,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
