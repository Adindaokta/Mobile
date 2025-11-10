import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service_model.dart';

class HttpService {
  static const String apiUrl =
      "https://68fc985496f6ff19b9f5a39b.mockapi.io/api/v1/service";

  static Future<List<ServiceModel>> fetchServices() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        return data.map((e) => ServiceModel.fromJson(e)).toList();
      } else {
        throw Exception("HTTP ${response.statusCode}");
      }
    } catch (e) {
      print("❌ HTTP Error: $e");
      return [];
    }
  }
}
