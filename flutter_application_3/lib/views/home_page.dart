import 'package:flutter/material.dart';
import 'http_comparison_page.dart';
import 'error_handling_page.dart';
import 'async_handling_page.dart';
import 'result_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🧺 Laundry App - HTTP Experiment'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeaderCard(),
            const SizedBox(height: 16),
            _buildExperimentButton(
              'Eksperimen 1: HTTP vs DIO',
              'Bandingkan performa fetch orders',
              Icons.compare_arrows,
              Colors.blue,
              () => Get.to(() => const HttpComparisonPage()),
            ),
            const SizedBox(height: 12),
            _buildExperimentButton(
              'Eksperimen 2: Error Handling',
              'Analisis penanganan error & logging',
              Icons.error_outline,
              Colors.orange,
              () => Get.to(() => const ErrorHandlingPage()),
            ),
            const SizedBox(height: 12),
            _buildExperimentButton(
              'Eksperimen 3: Async Handling',
              'Cuaca → Rekomendasi Laundry',
              Icons.wb_sunny,
              Colors.green,
              () => Get.to(() => const AsyncHandlingPage()),
            ),
            const SizedBox(height: 12),
            _buildExperimentButton(
              'Hasil & Analisis',
              'Lihat hasil pengujian lengkap',
              Icons.analytics,
              Colors.purple,
              () => Get.to(() => const ResultsPage()),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Card(
      elevation: 4,
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.science, size: 48, color: Colors.blue),
            const SizedBox(height: 12),
            Text(
              'Eksperimen HTTP Library',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade900,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'API: OpenWeatherMap + DummyJSON\n'
              'Theme: Smart Laundry Service',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExperimentButton(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}