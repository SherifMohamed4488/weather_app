import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_project_seventh/main.dart';
import 'package:weather_project_seventh/models/weather_model.dart';

import '../cubits/weather_cubit/get_weather_cubit.dart';
import '../cubits/weather_cubit/weather_cubit.dart';


class WeatherInfo extends StatelessWidget {

  WeatherInfo({required this.weather});

  WeatherModel weather ;



@override
  Widget build(BuildContext context) {

    var weatherModel = BlocProvider.of<GetWeatherCubit>(context).weatherModel!;

    return Container(

      decoration: BoxDecoration(
          
          gradient: LinearGradient(colors:[

            getThemeColor(weatherModel.condition),
            getThemeColor(weatherModel.condition)[300]!,
            getThemeColor(weatherModel.condition)[50]!,


          ], begin:Alignment.topCenter, end: Alignment.bottomCenter ),),

      child: Column(

        // mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Spacer(flex: 1,),
          Text(weatherModel.city , style: TextStyle(fontSize: 30 , fontWeight: FontWeight.bold),),

          Text("updated at ${weatherModel.date.hour}:${weatherModel.date.minute} " ,  style: TextStyle(fontSize: 19),),

          SizedBox(
            height: 30,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(
                flex: 1,
              ),
              Image.network(("https:${weatherModel.img!}"), height: 100,width: 100,),
              Spacer(
                flex: 2,
              ),
              Text("${weatherModel.temp.toInt()}" ,style: TextStyle(fontSize: 30 , fontWeight: FontWeight.bold)),
              Spacer(
                flex: 2,
              ),
              Column(
                children: [
                  Text("Maxtemp : ${weatherModel.maxTEmp.round()}" ,  style: TextStyle(fontSize: 17),),
                  Text("Mintemp : ${weatherModel.minTemp.round()}" , style: TextStyle(fontSize: 17 ),),

                ],
              ),
              Spacer(
                flex: 1,
              )

            ],
          ),
          SizedBox(
            height: 30,
          ),
          Text(weatherModel.condition ,  style: TextStyle(fontSize: 30 , fontWeight: FontWeight.bold),),
          Spacer(flex: 2,),

        ],




      ),
    );





  }
}

