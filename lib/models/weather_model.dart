

import 'package:flutter/cupertino.dart';

class WeatherModel{

  WeatherModel({required this.city , required this.date,

  required this.img, required this.temp, required this.minTemp,required this.maxTEmp,
  required this.condition,



});


  String city;
  DateTime date;
  String? img ;
  double temp;
  double minTemp;
  double maxTEmp;
  String condition ;


  factory WeatherModel.fromjson(json){

   return WeatherModel (

     city: json["location"]["name"],
     date: DateTime.parse(json["current"]["last_updated"]) ,
     img: json ["forecast"]["forecastday"][0]["day"]["condition"]["icon"],
     temp: json["forecast"]["forecastday"][0]["day"]["avgtemp_c"],
     maxTEmp:  json["forecast"]["forecastday"][0]["day"]["maxtemp_c"],
     minTemp:  json["forecast"]["forecastday"][0]["day"]["mintemp_c"],
     condition: json ["forecast"]["forecastday"][0]["day"]["condition"]["text"],


   );

  }
}