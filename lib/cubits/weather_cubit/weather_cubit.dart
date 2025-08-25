

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/get_weather_states.dart';
import 'package:weather_project_seventh/cubits/weather_cubit/weather_states.dart';
import 'package:weather_project_seventh/models/get_weather.dart';
import 'package:weather_project_seventh/models/weather_model.dart';

class WeatherCubit extends Cubit<WeatherStates> {

  WeatherCubit(this.WeatherData) : super(WeatherInitial());

  GetWeather WeatherData ;

  WeatherModel? weatherModel;

  void getWeather({required String city})async{

    emit(WeatherLoading());

   try {

     weatherModel = await WeatherData.getHttp(cityName: city);
     emit(WeatherSuccess(weatherModel!));

   } on Exception catch (e) {

     emit(WeatherFailed());
   }


  }




}