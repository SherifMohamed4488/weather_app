import 'package:flutter/material.dart';
import 'package:weather_project_seventh/models/weather_model.dart';
import 'package:weather_project_seventh/widgets/weather_info.dart';


class WeatherPage extends StatelessWidget {


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        actions: [IconButton(onPressed: () {


        }, icon: Icon(Icons.search,
          color: Colors.white,))
        ],
        title: Text("Weather App", style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xff2196F4),),

      // body: WeatherInfo() ,

    );
  }
}