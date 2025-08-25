import 'package:flutter/material.dart';

class HomeInfo extends StatelessWidget {


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
                "there is no weather 😔 start", style: TextStyle(fontSize: 34,)),
            Text(" searching now 🔍", style: TextStyle(fontSize: 34,)),


          ]
      ),
    );
  }
}
