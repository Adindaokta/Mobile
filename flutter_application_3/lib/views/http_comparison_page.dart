import 'package:flutter/material.dart';
import '../controllers/http_experiment_controller.dart';

class HttpComparisonPage extends StatelessWidget {
  const HttpComparisonPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HttpExperimentController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('HTTP vs DIO'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info Card
            Card(
              color: Colors.blue.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.info_outline, size: 40, color: Colors.blue),
                    SizedBox(height: 12),
                    Text(
                      'Fetch Laundry Orders',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'API: DummyJSON /users (10 orders)\n'
                      'Bandingkan response time & error handling',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),

            // Test Buttons
            ElevatedButton.icon(
              onPressed: () => controller.testHttpLibrary(),
              icon: const Icon(Icons.http),
              label: const Text('Test HTTP Library'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 12),
            
            ElevatedButton.icon(
              onPressed: () => controller.testDioLibrary(),
              icon: const Icon(Icons.flash_on),
              label: const Text('Test DIO Library'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),
            
            const SizedBox(height: 12),
            
            ElevatedButton.icon(
              onPressed: () => controller.compareLibraries(),
              icon: const Icon(Icons.compare_arrows),
              label: const Text('Compare Both'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(16),
              ),
            ),

            const SizedBox(height: 24),

            // Loading Indicator
            Obx(() => controller.isLoading.value
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: CircularProgressIndicator(),
                    ),
                  )
                : const SizedBox.shrink()),

            // HTTP Result
            Obx(() {
              final result = controller.httpResult.value;
              if (result == null) return const SizedBox.shrink();
              
              return _buildResultCard(
                'HTTP Library Result',
                result,
                Colors.blue,
              );
            }),

            const SizedBox(height: 12),

            // DIO Result
            Obx(() {
              final result = controller.dioResult.value;
              if (result == null) return const SizedBox.shrink();
              
              return _buildResultCard(
                'DIO Library Result',
                result,
                Colors.green,
              );
            }),

            const SizedBox(height: 24),

            // Statistics
            Obx(() {
              final stats = controller.getStatistics();
              if (stats.isEmpty) return const SizedBox.shrink();
              
              return Card(
                color: Colors.purple.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '📊 Statistik Pengujian',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildStatRow(
                        'HTTP Avg Time',
                        '${stats['httpAvg'].toStringAsFixed(0)} ms',
                        Colors.blue,
                      ),
                      _buildStatRow(
                        'DIO Avg Time',
                        '${stats['dioAvg'].toStringAsFixed(0)} ms',
                        Colors.green,
                      ),
                      const Divider(),
                      _buildStatRow(
                        'HTTP Success Rate',
                        '${stats['httpSuccess']}/${stats['httpTotal']}',
                        Colors.blue,
                      ),
                      _buildStatRow(
                        'DIO Success Rate',
                        '${stats['dioSuccess']}/${stats['dioTotal']}',
                        Colors.green,
                      ),
                      const Divider(),
                      const SizedBox(height: 8),
                      Text(
                        stats['dioAvg'] < stats['httpAvg']
                            ? '🏆 Winner: DIO (${(stats['httpAvg'] - stats['dioAvg']).toStringAsFixed(0)}ms faster)'
                            : '🏆 Winner: HTTP (${(stats['dioAvg'] - stats['httpAvg']).toStringAsFixed(0)}ms faster)',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.purple,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, Map<String, dynamic> result, Color color) {
    final success = result['success'] as bool;
    final time = result['time'] as int;
    
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  success ? Icons.check_circle : Icons.error,
                  color: success ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('⏱️ Response Time: $time ms'),
            Text('📊 Status: ${success ? "Success ✅" : "Failed ❌"}'),
            if (!success && result['error'] != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  '❌ Error: ${result['error']}',
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            if (success && result['count'] != null)
              Text('✅ Orders fetched: ${result['count']} items'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}