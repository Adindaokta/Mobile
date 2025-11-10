import 'package:dio/dio.dart';
import '../models/service_model.dart';

class DioService {
  static const String baseUrl =
      "https://68fc985496f6ff19b9f5a39b.mockapi.io/api/v1";

  final Dio dio = Dio(BaseOptions(baseUrl: baseUrl))
    ..interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => print("📜 Dio Log: $obj"),
    ));

  Future<List<ServiceModel>> fetchServices() async {
    try {
      final response = await dio.get('/service');
      print("📡 STATUS: ${response.statusCode}");
      print("📦 RAW RESPONSE: ${response.data}");

      // Pastikan datanya memang list
      if (response.data is List) {
        final List data = response.data;
        return data.map((e) => ServiceModel.fromJson(e)).toList();
      } else {
        print("⚠️ Data bukan List! Bentuk: ${response.data.runtimeType}");
        return [];
      }
    } on DioException catch (e) {
      print("❌ Dio Error: ${e.message}");
      return [];
    } catch (e) {
      print("⚠️ Unexpected Error: $e");
      return [];
    }
  }
}
