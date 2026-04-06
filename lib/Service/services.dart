import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:iot_hackfest/Models/model.dart';

Future<WeatherApiResponse> fetchWeatherData({required String name}) async {
  final response = await http.get(
    Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$name&appid=b0eb4ae130691662b6ceb24c709e0508&units=metric',
    ),
  ); //
  if (response.statusCode == 200) {
    return WeatherApiResponse.fromJson(
      jsonDecode(response.body) as Map<String, dynamic>,
      print(response.body),
    );
  } else {
    if (response.statusCode != 200) {
      print('Error: ${response.statusCode} - ${response.reasonPhrase}');
    }
    throw Exception('Failed to load weather data'); //
  }
}
