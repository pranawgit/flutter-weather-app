import 'package:get/get.dart';
import 'package:iot_hackfest/Models/model.dart';
import 'package:iot_hackfest/Service/services.dart';

class WeatherController extends GetxController {
  final isLoading = false.obs;
  var weatherData = Rxn<WeatherApiResponse>();
  var errorMessage = ''.obs;

  void fetchWeather(String cityName) async {
    try {
      isLoading.value = true;
      WeatherApiResponse data = await fetchWeatherData(name: cityName);
      weatherData.value = data;
    } catch (e) {
      print('Error fetching weather data: $e');
      errorMessage.value = 'Failed to fetch weather data';
    } finally {
      isLoading.value = false;
    }
  }
}
