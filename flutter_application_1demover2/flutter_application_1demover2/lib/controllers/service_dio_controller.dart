import 'package:get/get.dart';
import '../models/service_model.dart';
import '../services/dio_service.dart';

class ServiceDioController extends GetxController {
  var services = <ServiceModel>[].obs;
  var isLoading = false.obs;
  var responseTime = 0.0.obs;
  final dioService = DioService();

  Future<void> fetchServices() async {
    try {
      isLoading.value = true;
      final stopwatch = Stopwatch()..start();

      final result = await dioService.fetchServices();

      stopwatch.stop();
      responseTime.value = stopwatch.elapsedMilliseconds / 1000;
      services.value = result;

      print("✅ Berhasil memuat ${services.length} layanan laundry!");
    } catch (e) {
      print("Error Dio Controller: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // 🔁 Eksperimen Async-Await (sesuai field baru)
  Future<void> getServiceAndRecommend() async {
    final data = await dioService.fetchServices();
    if (data.isNotEmpty) {
      final first = data.first;
      print("Layanan: ${first.title} - Harga: Rp${first.price}");
      final recommendation = await Future.delayed(
        const Duration(seconds: 1),
        () => "Rekomendasi: Gunakan ${first.title} untuk hasil cepat & rapi!",
      );
      print(recommendation);
    } else {
      print("❌ Tidak ada data layanan.");
    }
  }

  // 🔁 Eksperimen Callback Chaining (versi baru)
  void getServiceAndRecommendCallback() {
    dioService.fetchServices().then((data) {
      if (data.isNotEmpty) {
        final first = data.first;
        print("Layanan: ${first.title} - Harga: Rp${first.price}");
        Future.delayed(const Duration(seconds: 1), () {
          print("Rekomendasi: Gunakan ${first.title} untuk hasil cepat & rapi!");
        });
      } else {
        print("❌ Tidak ada data layanan.");
      }
    }).catchError((e) {
      print("Error Callback: $e");
    });
  }
}
