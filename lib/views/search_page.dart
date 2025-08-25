import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/get_weather_cubit.dart';
import 'package:weather_project_seventh/models/get_weather.dart';
import 'package:weather_project_seventh/models/weather_model.dart';

import '../cubits/weather_cubit/weather_cubit.dart';


class SearchPage extends StatelessWidget {


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Scaffold(

  appBar: AppBar(title: Text("search city" , style: TextStyle(color: Colors.white , fontSize: 25),),backgroundColor: Color(0xffFEAA40), ),


  body: Center(child: Padding(
    padding: const EdgeInsets.all(8.0),
    child: TextField(
      onSubmitted: (value)async{

        var getWeatherCubit = BlocProvider.of<GetWeatherCubit>(context);
        getWeatherCubit.getWeather(city: value);



        // weatherModel = await GetWeather().getHttp(cityName: value);
        Navigator.pop(context);

        // log(weatherModel!.city);


      },

      decoration: InputDecoration(
        labelStyle: TextStyle(color: Color(0xffFEAA40) , fontSize: 20),
        suffixIcon: Icon(Icons.search,color: Color(0xffFEAA40),),
        labelText: "search" ,
        contentPadding: EdgeInsets.symmetric(vertical: 30,horizontal: 16),

        hintText: "Enter the city",

        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),

             borderSide: BorderSide(color: Color(0xffFEAA40))

        )    ,

        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Color(0xffFEAA40)))
      ),

    ),
  )),

    );
  }
}

// WeatherModel? weatherModel ;

