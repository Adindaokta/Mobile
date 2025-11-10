import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/service_model.dart';

class ServiceHttpController extends GetxController {
  var services = <ServiceModel>[].obs;
  var isLoading = false.obs;
  var responseTime = 0.0.obs;

  Future<void> fetchServices() async {
    try {
      isLoading.value = true;
      final stopwatch = Stopwatch()..start();

      final response = await http.get(
        Uri.parse(''),
      );

      stopwatch.stop();
      responseTime.value = stopwatch.elapsedMilliseconds / 1000;

      print("🌐 HTTP STATUS: ${response.statusCode}");
      print("📦 HTTP RESPONSE: ${response.body}");

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        services.value = data.map((e) => ServiceModel.fromJson(e)).toList();
        print("✅ HTTP berhasil memuat ${services.length} layanan!");
      } else {
        throw Exception('Gagal memuat data: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error (HTTP): $e');
    } finally {
      isLoading.value = false;
    }
  }
}
