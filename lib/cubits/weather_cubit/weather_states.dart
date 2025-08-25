

import '../../models/weather_model.dart';

class WeatherStates {}


class WeatherInitial extends WeatherStates{}
class WeatherLoading extends WeatherStates{}

class WeatherSuccess extends WeatherStates{
  WeatherSuccess(this.weatherModel);

  WeatherModel weatherModel ;
}

class WeatherFailed extends WeatherStates{}
