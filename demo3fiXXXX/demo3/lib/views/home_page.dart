import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'service_api_page.dart';
import 'implicit_animation_page.dart';
import 'explicit_animation_page.dart';
import 'hero_animation_page.dart';

// Controller GetX untuk state
class HomeController extends GetxController {
  RxBool useMediaQuery = true.obs;
}

class HomePage extends StatelessWidget {
  HomePage({Key? key}) : super(key: key);

  final HomeController c = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🧺 Obral Laundry"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Switch Mode
            Card(
              color: Colors.blue.shade50,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Mode: ",
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        Switch(
                          value: c.useMediaQuery.value,
                          onChanged: (v) => c.useMediaQuery.value = v,
                        ),
                        Text(
                          c.useMediaQuery.value
                              ? "MediaQuery (Global)"
                              : "LayoutBuilder (Lokal)",
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    )),
              ),
            ),
            const SizedBox(height: 24),
            // Grid Feature Cards
            LayoutBuilder(builder: (context, constraints) {
              final screenWidth = MediaQuery.of(context).size.width;
              final crossAxisCount = c.useMediaQuery.value
                  ? (screenWidth > 900
                      ? 4
                      : screenWidth > 600
                          ? 3
                          : 2)
                  : (constraints.maxWidth > 700
                      ? 4
                      : constraints.maxWidth > 400
                          ? 3
                          : 2);

              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: [
                  _buildFeatureCard(
                    icon: Icons.cloud_download,
                    title: "Layanan API\n(HTTP & Dio)",
                    color: Colors.purple,
                    onTap: () => Get.to(() => const ServiceApiPage()),
                  ),
                  _buildFeatureCard(
                    icon: Icons.animation,
                    title: "Animasi Implisit",
                    color: Colors.orange,
                    onTap: () => Get.to(() => const ImplicitAnimationPage()),
                  ),
                  _buildFeatureCard(
                    icon: Icons.control_camera,
                    title: "Animasi Eksplisit",
                    color: Colors.green,
                    onTap: () => Get.to(() => const ExplicitAnimationPage()),
                  ),
                  _buildFeatureCard(
                    icon: Icons.star,
                    title: "Hero Animation",
                    color: Colors.blue,
                    onTap: () => Get.to(() => const HeroAnimationPage()),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }

  // Fungsi pembuat kartu
  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        color: color.withOpacity(0.15),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 40),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
