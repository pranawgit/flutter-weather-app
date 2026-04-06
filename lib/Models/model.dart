class WeatherApiResponse {
  final String cityName;
  final double temperature;
  final String description;
  final double humidity;
  final String icon;

  WeatherApiResponse({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.icon,
  });

  factory WeatherApiResponse.fromJson(Map<String, dynamic> json, void print) {
    return WeatherApiResponse(
      cityName: json['name'] as String,
      temperature: json['main']['temp'] as double,
      description: json['weather'][0]['description'] as String,
      humidity: json['main']['humidity'] as double,
      icon: json['weather'][0]["icon"],
    );
  }
}
