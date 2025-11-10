import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import '../models/service_model.dart';

class ServiceController extends GetxController {
  var httpData = <ServiceModel>[].obs;
  var dioData = <ServiceModel>[].obs;
  var loadingHttp = false.obs;
  var loadingDio = false.obs;

  final Dio dio = Dio(
    BaseOptions(baseUrl: 'https://68fc985496f6ff19b9f5a39b.mockapi.io/api/v1'),
  );

  /// 🔹 Ambil Data via HTTP
  Future<void> getServicesWithHttp() async {
    try {
      loadingHttp.value = true;
      final url = Uri.parse('https://68fc985496f6ff19b9f5a39b.mockapi.io/api/v1/service');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        httpData.value = data.map((e) => ServiceModel.fromJson(e)).toList();
      } else {
        Get.snackbar("Error HTTP", "Gagal memuat data (status ${response.statusCode})");
      }
    } catch (e) {
      Get.snackbar("Error HTTP", e.toString());
    } finally {
      loadingHttp.value = false;
    }
  }

  /// 🔹 Ambil Data via DIO
  Future<void> getServicesWithDio() async {
    try {
      loadingDio.value = true;
      final response = await dio.get('/service');
      final List data = response.data;
      dioData.value = data.map((e) => ServiceModel.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar("Error DIO", e.toString());
    } finally {
      loadingDio.value = false;
    }
  }

  /// 🔹 Ambil Semua Sekaligus
  Future<void> fetchServices() async {
    await Future.wait([
      getServicesWithHttp(),
      getServicesWithDio(),
    ]);
  }
}
