

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/get_weather_states.dart';
import 'package:weather_project_seventh/models/weather_model.dart';

import '../../models/get_weather.dart';

class GetWeatherCubit extends Cubit<WeatherState>{

  GetWeatherCubit() : super(NoWeatherState());

   WeatherModel? weatherModel;



  getWeather({required String city})async {

    emit(WeatherLoadedState());


     try{

      weatherModel = await GetWeather().getHttp(cityName: city);

     emit(WeatherSuccessedState(weatherModel!));


      }catch(e){

     emit(WeatherFailedState(e.toString()));

     }

    }



   }





