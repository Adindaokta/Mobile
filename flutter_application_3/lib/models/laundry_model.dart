// lib/models/laundry_model.dart

/// Model untuk merepresentasikan data Order Laundry simulasi.
class LaundryOrder {
  final int id;
  final String customerName;
  final String serviceType;
  final double weight;
  final String status;

  LaundryOrder({
    required this.id,
    required this.customerName,
    required this.serviceType,
    required this.weight,
    required this.status,
  });

  factory LaundryOrder.fromJson(Map<String, dynamic> json) {
    // Simulasi konversi data (misalnya dari DummyJSON users)
    final services = ['Cuci Kering', 'Cuci Setrika', 'Setrika Saja', 'Dry Clean'];
    final statuses = ['Proses', 'Selesai', 'Siap Diambil', 'Diantar'];
    
    return LaundryOrder(
      id: json['id'] ?? 0,
      customerName: '${json['firstName'] ?? 'Unknown'} ${json['lastName'] ?? ''}',
      serviceType: services[json['id'] % services.length],
      weight: (json['age'] % 10 + 1).toDouble(),
      status: statuses[json['id'] % statuses.length],
    );
  }
}

/// Model untuk merepresentasikan data Cuaca (dari OpenWeatherMap)
/// Digunakan sebagai input untuk mendapatkan rekomendasi layanan laundry.
class WeatherData {
  final String city;
  final double temperature; // Dalam Celsius
  final String description;
  final String icon;
  final double humidity;
  final String recommendation; // Rekomendasi layanan Laundry

  WeatherData({
    required this.city,
    required this.temperature,
    required this.description,
    required this.icon,
    required this.humidity,
    required this.recommendation,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    // Parse data dari OpenWeatherMap API
    final temp = (json['main']?['temp'] ?? 298.15) - 273.15; // Kelvin to Celsius
    final desc = json['weather']?[0]?['description'] ?? 'Clear';
    final iconCode = json['weather']?[0]?['icon'] ?? '01d';
    final humidity = json['main']?['humidity']?.toDouble() ?? 50.0;
    
    return WeatherData(
      city: json['name'] ?? 'Unknown',
      temperature: double.parse(temp.toStringAsFixed(1)), // Pembulatan 1 desimal
      description: desc,
      icon: iconCode,
      humidity: humidity,
      recommendation: _getRecommendation(temp, desc, humidity),
    );
  }

  /// Logika Bisnis: Menentukan rekomendasi laundry berdasarkan cuaca.
  static String _getRecommendation(double temp, String desc, double humidity) {
    if (desc.toLowerCase().contains('rain') || desc.toLowerCase().contains('drizzle')) {
      return '🌧️ Hujan! Gunakan Indoor Drying Service - Jangan jemur di luar';
    }
    if (temp > 32) {
      return '☀️ Cuaca Panas! Cuci Express recommended - Cepat kering dalam 6 jam';
    }
    if (temp < 20) {
      return '❄️ Cuaca Dingin - Dry Clean lebih baik, pengeringan butuh waktu lama';
    }
    if (humidity > 80) {
      return '💧 Kelembaban Tinggi - Pakai mesin pengering, jangan dijemur';
    }
    if (temp >= 25 && temp <= 32 && humidity < 70) {
      return '✨ Cuaca Perfect! Cuci Regular - Ideal untuk pengeringan alami';
    }
    return '👔 Cuaca Baik - Semua layanan tersedia';
  }
}

/// Model untuk data minimal order status. (Digunakan untuk eksperimen Chained Request)
class OrderInfo {
  final String id;
  final String currentStatus;
  
  OrderInfo({required this.id, required this.currentStatus});
}

/// Model untuk hasil perbandingan Asynchronous.
/// PENTING: Kelas ini yang dibutuhkan oleh AsyncHandlingPage.
class AsyncComparisonResult {
  final bool success;
  final int time;
  final String method;
  final String? error;
  
  // Data dari API/proses chained request
  final String? orderId;
  final String? recommendation;
  final bool? servicesAvailable;

  AsyncComparisonResult({
    required this.success,
    required this.time,
    required this.method,
    this.error,
    this.orderId,
    this.recommendation,
    this.servicesAvailable,
  });
}
