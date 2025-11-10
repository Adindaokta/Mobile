import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/service_http_controller.dart';
import '../controllers/service_dio_controller.dart';

class ServiceView extends StatelessWidget {
  final httpCtrl = Get.put(ServiceHttpController());
  final dioCtrl = Get.put(ServiceDioController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Laundry Service ")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              //tombol http
              ElevatedButton(
                onPressed: () => httpCtrl.fetchServices(),
                child: const Text("Load with HTTP"),
              ),
              const SizedBox(height: 8),
              Obx(() => Text("HTTP Time: ${httpCtrl.responseTime.value}s")),

              // tombol dio
              const Divider(height: 30, thickness: 1),
              ElevatedButton(
                onPressed: () => dioCtrl.fetchServices(),
                child: const Text("Load with Dio"),
              ),
              const SizedBox(height: 8),
              Obx(() => Text("DIO Time: ${dioCtrl.responseTime.value}s")),

              // === Eksperimen Async Handling ===
              const Divider(height: 30, thickness: 1),
              ElevatedButton(
                onPressed: () => dioCtrl.getServiceAndRecommend(),
                child: const Text("Async–Await Chained Request"),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () => dioCtrl.getServiceAndRecommendCallback(),
                child: const Text("Callback Chained Request"),
              ),

              // === DATA HASIL HTTP ===
              const Divider(height: 30, thickness: 1),
              const Text(
                "Data dari HTTP",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),
              Obx(() {
                if (httpCtrl.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (httpCtrl.services.isEmpty) {
                  return const Text("Belum ada data dari HTTP.");
                }
                return Column(
                  children: httpCtrl.services.map((service) {
                    return Card(
                      child: ListTile(
                        leading: Image.network(service.image,
                            width: 40, height: 40, fit: BoxFit.cover),
                        title: Text(service.title),
                        subtitle: Text(
                            "Harga: Rp${service.price}\n${service.description}"),
                      ),
                    );
                  }).toList(),
                );
              }),

              // === DATA HASIL DIO ===
              const Divider(height: 30, thickness: 1),
              const Text(
                "Data dari DIO",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),
              Obx(() {
                if (dioCtrl.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (dioCtrl.services.isEmpty) {
                  return const Text("Belum ada data dari DIO.");
                }
                return Column(
                  children: dioCtrl.services.map((service) {
                    return Card(
                      child: ListTile(
                        leading: Image.network(service.image,
                            width: 40, height: 40, fit: BoxFit.cover),
                        title: Text(service.title),
                        subtitle: Text(
                            "Harga: Rp${service.price}\n${service.description}"),
                      ),
                    );
                  }).toList(),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
