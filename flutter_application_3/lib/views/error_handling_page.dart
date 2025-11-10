import 'package:flutter/material.dart';

class ErrorHandlingPage extends StatelessWidget {
  const ErrorHandlingPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error Handling & Logging'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              color: Colors.orange.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.error_outline, size: 40, color: Colors.orange),
                    SizedBox(height: 12),
                    Text(
                      'Analisis Error Handling',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Membandingkan mekanisme penanganan error\n'
                      'antara HTTP (manual) dan DIO (built-in)',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // HTTP Error Handling
            _buildComparisonCard(
              'HTTP Library',
              Colors.blue,
              [
                '❌ Manual try-catch required',
                '❌ No built-in interceptor',
                '❌ Basic error messages',
                '❌ Manual logging needed',
                '❌ Sulit debug untuk error kompleks',
                '✅ Lightweight & simple',
                '✅ Cocok untuk use case sederhana',
              ],
            ),
            
            const SizedBox(height: 16),
            
            // DIO Error Handling
            _buildComparisonCard(
              'DIO Library',
              Colors.green,
              [
                '✅ Automatic error handling',
                '✅ Built-in interceptors',
                '✅ Detailed error types (timeout, network, etc)',
                '✅ Automatic request/response logging',
                '✅ Retry mechanism support',
                '✅ Easy debugging dengan log lengkap',
                '✅ Production-ready',
              ],
            ),

            const SizedBox(height: 24),

            // Code Example
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '💻 Contoh Error Handling',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '// HTTP (Manual)\n'
                        'try {\n'
                        '  final response = await http.get(url);\n'
                        '  if (response.statusCode == 200) {\n'
                        '    // Success\n'
                        '  } else {\n'
                        '    // Error tapi tidak detail\n'
                        '  }\n'
                        '} catch (e) {\n'
                        '  print("Error: \$e"); // Basic error\n'
                        '}\n\n'
                        '// DIO (Automatic)\n'
                        'try {\n'
                        '  final response = await dio.get(url);\n'
                        '  // Auto handle success\n'
                        '} on DioException catch (e) {\n'
                        '  switch (e.type) {\n'
                        '    case DioExceptionType.connectionTimeout:\n'
                        '      // Handle timeout\n'
                        '    case DioExceptionType.badResponse:\n'
                        '      // Handle bad response\n'
                        '    // ... detailed error types\n'
                        '  }\n'
                        '}',
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Logging Comparison
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '📝 Perbandingan Logging',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildLogItem(
                      'HTTP',
                      'Manual print() statements',
                      'Tidak ada log otomatis',
                      Colors.red,
                    ),
                    const SizedBox(height: 8),
                    _buildLogItem(
                      'DIO',
                      'LogInterceptor built-in',
                      'Request, Response, Error auto-logged',
                      Colors.green,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Conclusion
            Card(
              color: Colors.purple.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🎯 Kesimpulan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '• DIO lebih unggul untuk aplikasi production karena '
                      'memiliki error handling yang lengkap dan automatic logging\n\n'
                      '• HTTP cocok untuk proyek sederhana yang tidak membutuhkan '
                      'fitur advanced atau debugging kompleks\n\n'
                      '• Interceptor DIO sangat membantu untuk debugging, monitoring, '
                      'dan menambahkan custom header/token\n\n'
                      '• Error types di DIO lebih spesifik, memudahkan handling '
                      'berbagai kondisi error (timeout, network, server error, dll)',
                      style: TextStyle(height: 1.5),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Real Example
            Card(
              color: Colors.green.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '💡 Contoh Kasus Real: Laundry App',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildRealExample(
                      'Timeout saat fetch orders',
                      'HTTP: "SocketException"',
                      'DIO: "Connection timeout - Server tidak merespon"',
                    ),
                    const Divider(height: 20),
                    _buildRealExample(
                      'Server down (503)',
                      'HTTP: "Status: 503"',
                      'DIO: "Bad response: 503 - Service Unavailable"',
                    ),
                    const Divider(height: 20),
                    _buildRealExample(
                      'No internet connection',
                      'HTTP: "Network error"',
                      'DIO: "Connection error - Cek koneksi internet"',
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

  Widget _buildComparisonCard(String title, Color color, List<String> features) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    title.contains('HTTP') ? Icons.http : Icons.flash_on,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...features.map((feature) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                feature,
                style: const TextStyle(height: 1.4),
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildLogItem(String library, String title, String description, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          color == Colors.green ? Icons.check_circle : Icons.cancel,
          color: color,
          size: 20,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$library: $title',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRealExample(String scenario, String httpResult, String dioResult) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '📌 $scenario',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          '🔴 $httpResult',
          style: const TextStyle(fontSize: 12, color: Colors.red),
        ),
        const SizedBox(height: 2),
        Text(
          '🟢 $dioResult',
          style: const TextStyle(fontSize: 12, color: Colors.green),
        ),
      ],
    );
  }
}