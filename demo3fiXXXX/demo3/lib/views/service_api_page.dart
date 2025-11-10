import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/service_controller.dart';

class ServiceApiPage extends StatelessWidget {
  const ServiceApiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ServiceController());
    controller.fetchServices();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Perbandingan HTTP vs Dio"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        // Jika loading dua-duanya
        if (controller.loadingHttp.value && controller.loadingDio.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "📡 Data via HTTP",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              controller.loadingHttp.value
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.httpData.length,
                      itemBuilder: (context, i) {
                        final item = controller.httpData[i];
                        return Card(
                          color: Colors.blue.shade50.withOpacity(0.3),
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: Image.network(
                              item.image,
                              width: 40,
                              height: 40,
                              errorBuilder: (context, _, __) =>
                                  const Icon(Icons.image_not_supported),
                            ),
                            title: Text(item.title),
                            subtitle: Text(
                              "${item.description}\nRp ${item.price}",
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            isThreeLine: true,
                            trailing: const Icon(Icons.cloud,
                                color: Colors.blueAccent),
                          ),
                        );
                      },
                    ),
              const SizedBox(height: 24),
              const Text(
                "⚙️ Data via DIO",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              controller.loadingDio.value
                  ? const Center(child: CircularProgressIndicator())
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.dioData.length,
                      itemBuilder: (context, i) {
                        final item = controller.dioData[i];
                        return Card(
                          color: Colors.blue.shade100.withOpacity(0.4),
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: Image.network(
                              item.image,
                              width: 40,
                              height: 40,
                              errorBuilder: (context, _, __) =>
                                  const Icon(Icons.image_not_supported),
                            ),
                            title: Text(item.title),
                            subtitle: Text(
                              "${item.description}\nRp ${item.price}",
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            isThreeLine: true,
                            trailing: const Icon(Icons.data_usage,
                                color: Colors.blue),
                          ),
                        );
                      },
                    ),
            ],
          ),
        );
      }),
    );
  }
}
