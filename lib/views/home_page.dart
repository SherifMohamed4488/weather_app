import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/get_weather_cubit.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/get_weather_states.dart';
import 'package:weather_project_seventh/main.dart';
import 'package:weather_project_seventh/views/search_page.dart';
import 'package:weather_project_seventh/widgets/home_info.dart';
import 'package:weather_project_seventh/widgets/weather_info.dart';

import '../cubits/weather_cubit/weather_cubit.dart';
import '../cubits/weather_cubit/weather_states.dart';





class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Scaffold(

         appBar:
         AppBar(
           backgroundColor : getThemeColor(BlocProvider.of<GetWeatherCubit>(context).weatherModel?.condition) ,
            actions: [IconButton(onPressed: (){


        Navigator.push(context, MaterialPageRoute(builder: (context){
          return SearchPage();
        })
        // Navigator.pop(context)
              );

         }, icon:Icon(Icons.search,
            color: Colors.black,
         ),),],
           title : Text("Weather App" ,
              style: TextStyle(color: Colors.black),
           ) ,
            // backgroundColor: Color(0xff2196F4),
         ),

         body:BlocBuilder<GetWeatherCubit , WeatherState> (

          builder: (context ,state){

             // if(state is NoWeatherState){
             //
             //   return HomeInfo();
             // }else if (state is WeatherLoadedState){
             //
             // return WeatherInfo(weather: state.weatherModel,);
             // }else{
             //  return Text("there was an error");
             //
             //  }
            if(state is NoWeatherState){

              return HomeInfo();
            }else if( state is WeatherLoadedState){

              return Center(child: CircularProgressIndicator());

            }else if (state is WeatherSuccessedState){

              return WeatherInfo(weather: state.weatherModel,);
            }else{
              return Text("there was an error");

            }


            }

          //
          //   if(state is WeatherLoading){
          //
          //
          //     return Center(child: CircularProgressIndicator());
          //
          //     // return HomeInfo();
          //   }else if (state is WeatherSuccess){
          //
          //     return WeatherInfo(weather: state.weatherModel,);
          //   }else if(state is WeatherFailed){
          //     return Text("there was an error");
          //
          //   }else{
          //      return HomeInfo();
          //
          //
          //   }
          //
          //
          // }


         )

         // weatherModel == null ? HomeInfo() : WeatherInfo(),

    );
  }
}
     
