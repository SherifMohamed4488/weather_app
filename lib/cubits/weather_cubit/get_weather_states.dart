
import 'package:weather_project_seventh/models/weather_model.dart';

class WeatherState {}

class NoWeatherState extends WeatherState{}

class WeatherLoadedState extends WeatherState{}

class WeatherSuccessedState extends WeatherState{

  WeatherSuccessedState(this.weatherModel);


  WeatherModel weatherModel ;

}


class WeatherFailedState extends WeatherState{

  final String errmsg;

  WeatherFailedState(this.errmsg);
}