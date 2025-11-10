import 'package:flutter/material.dart';

class AsyncHandlingPage extends StatelessWidget {
  const AsyncHandlingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Async Handling Demo'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Percobaan Asynchronous Result',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Contoh penggunaan card hasil async
            _buildAsyncResultCard('Async Result', 'Success ✅', Colors.green),
            const SizedBox(height: 12),
            _buildAsyncResultCard('Remaining Result', 'In Progress ⏳', Colors.orange),
            const SizedBox(height: 12),
            _buildAsyncResultCard('Final Result', 'Failed ❌', Colors.red),

            const SizedBox(height: 24),
            const Divider(),
            const Text(
              'Catatan:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text(
              '- Kartu di atas hanya contoh tampilan hasil async\n'
              '- Warna dan teks bisa disesuaikan sesuai hasil asli dari API / Future',
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget pembuat kartu hasil async
  Widget _buildAsyncResultCard(String title, String result, Color color) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: color.withOpacity(0.08),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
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
            Text(
              result,
              style: TextStyle(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
