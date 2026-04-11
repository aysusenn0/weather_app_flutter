import 'package:dio/dio.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/models/WeatherModel.dart';

class WeatherService {
  Future<String> _getLocation() async {
    final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }
    final Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final List<Placemark> placeMark = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    print(placeMark);
    final String? city = placeMark[0].administrativeArea ?? "ankara";

    if (city == null) Future.error("Şehir bulunamadı.");
    return city!;
  }

  Future<List<WeatherModel>> getWeatherData() async {
    final String city = await _getLocation();
    final String url =
        "https://api.collectapi.com/weather/getWeather?lang=tr&city=$city";
    const Map<String, dynamic> headers = {
      "authorization": "apikey 4I8DBYg8ETDeJrEZwwa0Pl:3Ht4IwjahVH2H75O2ecEDa",
      "content-type": "application/json",
    };

    final dio = Dio();

    final response = await dio.get(url, options: Options(headers: headers));
    if (response.statusCode != 200) {
      return Future.error("Hava durumu alınamadı.");
    }

    final List list = response.data;

    final List<WeatherModel> weatherList = list
        .map((e) => WeatherModel.fromJson(e))
        .toList();

    return weatherList;
  }
}
