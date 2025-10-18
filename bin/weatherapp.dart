import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

void main() async {
  stdout.write("Enter city name: ");
  String city = stdin.readLineSync().toString();
  if (city.isNotEmpty) {
    var URl = Uri.parse(
      "https://weather-api167.p.rapidapi.com/api/weather/current?place=$city&units=standard&lang=en&mode=json",
    );

    Map<String, String> headers = {
      "x-rapidapi-host": "weather-api167.p.rapidapi.com",
      "x-rapidapi-key": "569ffbb32amsh7d6915c9b98951cp12da87jsnba314ff1a7c4",
    };

    var response = await http.get(URl, headers: headers);
    try {
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        print(data);
        var cityName = data['name'];
        var country = data['sys']['country'];
        var main = data['weather'][0]['main'];
        var desc = data['weather'][0]['description'];
        var tempK = data['main']['temprature'];
        var feelsK = data['main']['temprature_feels_like'];
        var humidity = data['main']['humidity'];
        var wind = data['wind']['speed'];
        var direction = data['wind']['direction'];
        var sunrise = data['sys']['sunrise_txt'];
        var sunset = data['sys']['sunset_txt'];

        // Convert Kelvin → Celsius
        double tempC = tempK - 273.15;
        double feelsC = feelsK - 273.15;

      





File file = File("Weatherinfo.txt");
List<String> weatherData=[
"📍 Location: $cityName, $country",
"🌡️ Temperature: ${tempC.toStringAsFixed(1)}°C (feels like ${feelsC.toStringAsFixed(1)}°C)",
"💧 Humidity: $humidity%",
"🌬️ Wind: $wind m/s from $direction",
"☁️ Condition: $main — $desc",
"🌅 Sunrise: $sunrise",
"🌇 Sunset: $sunset"
];

file.writeAsString(weatherData.join('\n'));

      } else {
        print("❌ Failed to fetch weather data. Status: ${response.statusCode}");
        print("Response body: ${response.body}");
      }
    } catch (e) {
      print("Error:$e");
    }
  } else {
    print("City cant be null");
    main();
  }
}
