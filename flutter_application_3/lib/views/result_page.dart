import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/http_experiment_controller.dart';

class ResultsPage extends StatelessWidget {
  const ResultsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HttpExperimentController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hasil & Analisis'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => controller.clearResults(),
            tooltip: 'Clear Results',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Card(
              color: Colors.purple.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.analytics, size: 48, color: Colors.purple),
                    SizedBox(height: 12),
                    Text(
                      'Hasil Eksperimen Lengkap',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Analisis performa HTTP Library & Async Handling',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Test Results Table
            Obx(() {
              if (controller.testResults.isEmpty) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        Icon(Icons.info_outline, size: 48, color: Colors.grey.shade400),
                        const SizedBox(height: 16),
                        Text(
                          'Belum ada hasil pengujian',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Lakukan eksperimen pada halaman sebelumnya',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '📋 Riwayat Pengujian',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          headingRowColor: MaterialStateProperty.all(Colors.purple.shade50),
                          columns: const [
                            DataColumn(label: Text('No')),
                            DataColumn(label: Text('Library')),
                            DataColumn(label: Text('Time (ms)')),
                            DataColumn(label: Text('Status')),
                          ],
                          rows: controller.testResults.asMap().entries.map((entry) {
                            final index = entry.key;
                            final test = entry.value;
                            return DataRow(
                              cells: [
                                DataCell(Text('${index + 1}')),
                                DataCell(
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: test['library'] == 'HTTP' 
                                          ? Colors.blue.shade100 
                                          : Colors.green.shade100,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      test['library'],
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: test['library'] == 'HTTP' 
                                            ? Colors.blue.shade900 
                                            : Colors.green.shade900,
                                      ),
                                    ),
                                  ),
                                ),
                                DataCell(Text('${test['time']} ms')),
                                DataCell(
                                  Icon(
                                    test['success'] ? Icons.check_circle : Icons.cancel,
                                    color: test['success'] ? Colors.green : Colors.red,
                                    size: 20,
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),

            // Statistics Summary
            Obx(() {
              final stats = controller.getStatistics();
              if (stats.isEmpty) return const SizedBox.shrink();

              final httpAvg = stats['httpAvg'] as double;
              final dioAvg = stats['dioAvg'] as double;
              final winner = dioAvg < httpAvg ? 'DIO' : 'HTTP';
              final difference = (httpAvg - dioAvg).abs();

              return Card(
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '📊 Statistik Performa',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              'HTTP',
                              '${httpAvg.toStringAsFixed(0)} ms',
                              Colors.blue,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildStatCard(
                              'DIO',
                              '${dioAvg.toStringAsFixed(0)} ms',
                              Colors.green,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '🏆 Winner: $winner',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${difference.toStringAsFixed(0)}ms lebih cepat',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 16),

            // Final Analysis
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '🎯 Analisis & Kesimpulan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildAnalysisSection(
                      '1. HTTP vs DIO',
                      [
                        'DIO umumnya lebih cepat karena optimasi internal',
                        'DIO memiliki error handling yang lebih baik',
                        'DIO lebih cocok untuk production apps',
                        'HTTP lebih ringan untuk use case sederhana',
                      ],
                    ),
                    const Divider(height: 24),
                    _buildAnalysisSection(
                      '2. Error Handling',
                      [
                        'DIO automatic error detection & logging',
                        'HTTP membutuhkan manual try-catch',
                        'DIO interceptor sangat membantu debugging',
                        'DIO error types lebih spesifik & detailed',
                      ],
                    ),
                    const Divider(height: 24),
                    _buildAnalysisSection(
                      '3. Async Handling',
                      [
                        'Async-await lebih readable & maintainable',
                        'Callback chaining sulit di-debug',
                        'Async-await adalah best practice modern',
                        'Performance keduanya hampir sama',
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Recommendations
            Card(
              color: Colors.purple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '💡 Rekomendasi untuk Laundry App',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildRecommendation(
                      'Library HTTP',
                      'Gunakan DIO',
                      'Untuk production app seperti Laundry, '
                      'DIO lebih unggul dengan error handling & logging yang lengkap',
                      Colors.green,
                    ),
                    const SizedBox(height: 12),
                    _buildRecommendation(
                      'Async Method',
                      'Gunakan Async-Await',
                      'Kode lebih clean, mudah dipahami tim, dan lebih maintainable',
                      Colors.blue,
                    ),
                    const SizedBox(height: 12),
                    _buildRecommendation(
                      'Error Handling',
                      'Implement DioException',
                      'Tangani berbagai error types (timeout, network, server error) '
                      'untuk UX yang lebih baik',
                      Colors.orange,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Use Case Table
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📱 Use Case Laundry App',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildUseCaseItem(
                      'Fetch Orders',
                      'DIO + Async-Await',
                      'Fast & reliable untuk menampilkan daftar order',
                    ),
                    _buildUseCaseItem(
                      'Weather Check',
                      'DIO + Async-Await',
                      'Chained request untuk rekomendasi layanan',
                    ),
                    _buildUseCaseItem(
                      'Error Handling',
                      'DIO Exception Types',
                      'Timeout, network, dan server error handling',
                    ),
                    _buildUseCaseItem(
                      'Logging & Debug',
                      'DIO LogInterceptor',
                      'Automatic logging semua request/response',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisSection(String title, List<String> points) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        ...points.map((point) => Padding(
          padding: const EdgeInsets.only(bottom: 4, left: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
              Expanded(child: Text(point, style: const TextStyle(fontSize: 13))),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildRecommendation(String category, String recommendation, String reason, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.check_circle, color: color, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  category,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '✅ $recommendation',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            reason,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildUseCaseItem(String useCase, String solution, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.purple.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.check, color: Colors.purple, size: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  useCase,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  solution,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.purple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}