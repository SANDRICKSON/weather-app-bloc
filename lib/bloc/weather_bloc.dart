import 'package:bloc/bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:meta/meta.dart';
import 'package:weather/weather.dart';

part 'weather_event.dart';

part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  WeatherBloc() : super(WeatherInitial()) {
    on<WeatherEvent>((event, emit) async {
      emit(WeatherLoading());
      try {
        WeatherFactory weatherFactory = WeatherFactory(
          "API_KEY",
          language: Language.ENGLISH,
        );
        Position position = await Geolocator.getCurrentPosition();
        Weather weather = await weatherFactory.currentWeatherByLocation(
          position.latitude,
          position.longitude,
        );
        emit(WeatherSuccess(weather));
      } catch (e) {}
    });
  }
}

class FetchWeather extends WeatherEvent {
  final Position position;

  FetchWeather(this.position);

  @override
  List<Object> get props => [position];
}
