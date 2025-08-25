



import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_project_seventh/models/weather_model.dart';

class GetWeather{




  final dio = Dio();

  Future<WeatherModel> getHttp({required String cityName}) async {
    String baseUrl = "https://api.weatherapi.com/v1";
    String apiKey = "ff319936ff6146a888f83128250905";

    try {
      final response = await dio.get(
          '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=10');
      print(response);

      WeatherModel weatherModel = WeatherModel.fromjson(response.data);
      return weatherModel;

    }on DioException catch (e) {
      final String errMessage = e.response?.data["error"]["message"] ?? "Oopss there was an error , try later " ;
     throw Exception (errMessage);
    }catch (e){

     log(e.toString());
      throw Exception("Oops there was an error , try later ");
    }

  }

}