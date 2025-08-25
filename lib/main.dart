import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/get_weather_cubit.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/get_weather_states.dart';
import 'package:weather_project_seventh/models/get_weather.dart';
import 'package:weather_project_seventh/views/home_page.dart';

import 'cubits/weather_cubit/weather_cubit.dart';



void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  MultiBlocProvider(

      providers: [

           BlocProvider(   create: (context) => GetWeatherCubit(),
                   ),

        BlocProvider( create: (context) => WeatherCubit(GetWeather()),
        ),



      ],
      // create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit,WeatherState>(
            builder: (context,state)
       { return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(

               // useMaterial3: false,
                 appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.white),),

            primarySwatch: getThemeColor(BlocProvider.of<GetWeatherCubit>(context).weatherModel?.condition),

            ),

            home: HomePage(),


          );
        }

  )
      ),
    );
  }
}



MaterialColor getThemeColor(String? day) {





  if(day == null){
    return Colors.blue;
  }
  day = day.toLowerCase();


   if (day.contains("sunny") || day.contains("clear")) {
    return Colors.amber;
  } else if (day.contains("partly cloudy") || day.contains("cloudy") || day.contains("overcast")) {
    return Colors.blueGrey;
  } else if (day.contains("mist") || day.contains("fog")) {
    return Colors.grey;
  } else if (day.contains("patchy rain") || day.contains("light rain") || day.contains("drizzle")) {
    return Colors.lightBlue;
  } else if (day.contains("moderate rain") || day.contains("heavy rain")) {
    return Colors.blue;
  } else if (day.contains("freezing rain") || day.contains("freezing drizzle")) {
    return Colors.teal;
  } else if (day.contains("sleet")) {
    return Colors.cyan;
  } else if (day.contains("snow") || day.contains("blizzard") || day.contains("blowing snow")) {
    return Colors.indigo;
  } else if (day.contains("ice pellets")) {
    return Colors.deepPurple;
  } else if (day.contains("thunder")) {
    return Colors.deepOrange;
  } else {
    return Colors.blueGrey; // fallback/default
  }
}


