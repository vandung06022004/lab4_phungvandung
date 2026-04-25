class ApiConfig {
  static const String baseUrl = '[https://api.openweathermap.org/data/2.5](https://api.openweathermap.org/data/2.5)';

  // Lấy API Key từ file .env thông qua flutter_dotenv
  // Lưu ý: Phải init dotenv trong main.dart trước
  static const String apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');

  static const String currentWeather = '/weather';
  static const String forecast = '/forecast';

  static String buildUrl(String endpoint, Map<String, dynamic> params) {
    final Uri uri = Uri.parse('$baseUrl$endpoint');

    // Thêm các tham số mặc định cho mọi request
    final Map<String, dynamic> queryParams = Map.from(params);
    queryParams['appid'] = apiKey;
    queryParams['units'] = 'metric'; // Đơn vị Celsius
    queryParams['lang'] = 'vi';     // Trả về mô tả bằng tiếng Việt

    return uri.replace(queryParameters: queryParams).toString();
  }
}