import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import '../config/api_config.dart';
import '../models/laundry_model.dart';

class ApiService {
  // Dio instance dengan interceptor untuk logging
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  )..interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
      requestHeader: true,
      responseHeader: false,
      request: true,
      logPrint: (object) {
        print('🔵 DIO LOG: $object');
      },
    ));

  // ===== EKSPERIMEN 1: HTTP LIBRARY - Fetch Laundry Orders =====
  Future<Map<String, dynamic>> fetchOrdersWithHttp() async {
    final stopwatch = Stopwatch()..start();
    
    try {
      print('🔴 HTTP: Starting request...');
      final response = await http.get(
        Uri.parse('${ApiConfig.laundryBaseUrl}/users?limit=10'),
      );
      
      stopwatch.stop();
      print('🔴 HTTP: Response received in ${stopwatch.elapsedMilliseconds}ms');
      
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final users = jsonData['users'] as List;
        final orders = users.map((user) => LaundryOrder.fromJson(user)).toList();
        
        return {
          'success': true,
          'data': orders,
          'count': orders.length,
          'time': stopwatch.elapsedMilliseconds,
          'library': 'HTTP',
          'error': null,
        };
      } else {
        return {
          'success': false,
          'data': null,
          'count': 0,
          'time': stopwatch.elapsedMilliseconds,
          'library': 'HTTP',
          'error': 'HTTP Error: ${response.statusCode}',
        };
      }
    } catch (e) {
      stopwatch.stop();
      print('🔴 HTTP ERROR: $e');
      return {
        'success': false,
        'data': null,
        'count': 0,
        'time': stopwatch.elapsedMilliseconds,
        'library': 'HTTP',
        'error': 'Exception: ${e.toString()}',
      };
    }
  }

  // ===== EKSPERIMEN 1: DIO LIBRARY - Fetch Laundry Orders =====
  Future<Map<String, dynamic>> fetchOrdersWithDio() async {
    final stopwatch = Stopwatch()..start();
    
    try {
      print('🔵 DIO: Starting request...');
      final response = await _dio.get(
        '${ApiConfig.laundryBaseUrl}/users',
        queryParameters: {'limit': 10},
      );
      
      stopwatch.stop();
      print('🔵 DIO: Response received in ${stopwatch.elapsedMilliseconds}ms');
      
      final users = response.data['users'] as List;
      final orders = users.map((user) => LaundryOrder.fromJson(user)).toList();
      
      return {
        'success': true,
        'data': orders,
        'count': orders.length,
        'time': stopwatch.elapsedMilliseconds,
        'library': 'DIO',
        'error': null,
      };
    } on DioException catch (e) {
      stopwatch.stop();
      print('🔵 DIO ERROR: ${e.type} - ${e.message}');
      
      String errorMsg = 'Unknown error';
      
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          errorMsg = '⏱️ Connection timeout - Server tidak merespon';
          break;
        case DioExceptionType.sendTimeout:
          errorMsg = '📤 Send timeout - Gagal mengirim request';
          break;
        case DioExceptionType.receiveTimeout:
          errorMsg = '📥 Receive timeout - Gagal menerima data';
          break;
        case DioExceptionType.badResponse:
          errorMsg = '❌ Bad response: ${e.response?.statusCode}';
          break;
        case DioExceptionType.cancel:
          errorMsg = '🚫 Request cancelled';
          break;
        case DioExceptionType.connectionError:
          errorMsg = '🌐 Connection error - Cek koneksi internet';
          break;
        default:
          errorMsg = '⚠️ ${e.message ?? "Network error"}';
      }
      
      return {
        'success': false,
        'data': null,
        'count': 0,
        'time': stopwatch.elapsedMilliseconds,
        'library': 'DIO',
        'error': errorMsg,
      };
    } catch (e) {
      stopwatch.stop();
      print('🔵 DIO UNEXPECTED ERROR: $e');
      return {
        'success': false,
        'data': null,
        'count': 0,
        'time': stopwatch.elapsedMilliseconds,
        'library': 'DIO',
        'error': 'Unexpected error: ${e.toString()}',
      };
    }
  }

  // ===== EKSPERIMEN 3: ASYNC-AWAIT (Chained Request) =====
  // Step 1: Ambil cuaca → Step 2: Kasih rekomendasi layanan laundry
  Future<Map<String, dynamic>> fetchWeatherThenRecommendation() async {
    final stopwatch = Stopwatch()..start();
    
    try {
      print('🟢 ASYNC-AWAIT: Step 1 - Fetching weather...');
      
      // Step 1: Ambil data cuaca Malang
      final weatherResponse = await _dio.get(
        '${ApiConfig.weatherBaseUrl}/weather',
        queryParameters: {
          'q': 'Malang,ID',
          'appid': ApiConfig.weatherApiKey,
        },
      );
      
      print('🟢 ASYNC-AWAIT: Step 1 completed');
      
      // Parse weather data
      final weatherData = WeatherData.fromJson(weatherResponse.data);
      
      // Step 2: Simulasi processing untuk mendapatkan rekomendasi
      print('🟢 ASYNC-AWAIT: Step 2 - Processing recommendation...');
      await Future.delayed(const Duration(milliseconds: 300));
      
      // Step 3: Ambil daftar layanan yang tersedia
      final servicesResponse = await _dio.get('${ApiConfig.laundryBaseUrl}/products?limit=5');
      final services = servicesResponse.data['products'] as List;
      
      print('🟢 ASYNC-AWAIT: All steps completed');
      
      stopwatch.stop();
      
      return {
        'success': true,
        'weather': {
          'city': weatherData.city,
          'temp': weatherData.temperature,
          'description': weatherData.description,
          'humidity': weatherData.humidity,
        },
        'recommendation': weatherData.recommendation,
        'services': services.length,
        'time': stopwatch.elapsedMilliseconds,
        'method': 'ASYNC-AWAIT',
        'error': null,
      };
    } catch (e) {
      stopwatch.stop();
      print('🟢 ASYNC-AWAIT ERROR: $e');
      return {
        'success': false,
        'error': e.toString(),
        'time': stopwatch.elapsedMilliseconds,
        'method': 'ASYNC-AWAIT',
      };
    }
  }

  // ===== EKSPERIMEN 3: CALLBACK CHAINING =====
  // Same request tapi pakai .then() callback hell
  Future<Map<String, dynamic>> fetchWeatherThenRecommendationCallback() async {
    final stopwatch = Stopwatch()..start();
    
    print('🟡 CALLBACK: Starting chained request...');
    
    return _dio.get(
      '${ApiConfig.weatherBaseUrl}/weather',
      queryParameters: {
        'q': 'Malang,ID',
        'appid': ApiConfig.weatherApiKey,
      },
    ).then((weatherResponse) {
      print('🟡 CALLBACK: Weather fetched, parsing...');
      
      final weatherData = WeatherData.fromJson(weatherResponse.data);
      
      return Future.delayed(const Duration(milliseconds: 300)).then((_) {
        print('🟡 CALLBACK: Processing done, fetching services...');
        
        return _dio.get('${ApiConfig.laundryBaseUrl}/products?limit=5').then((servicesResponse) {
          print('🟡 CALLBACK: All done!');
          
          final services = servicesResponse.data['products'] as List;
          
          stopwatch.stop();
          
          return {
            'success': true,
            'weather': {
              'city': weatherData.city,
              'temp': weatherData.temperature,
              'description': weatherData.description,
              'humidity': weatherData.humidity,
            },
            'recommendation': weatherData.recommendation,
            'services': services.length,
            'time': stopwatch.elapsedMilliseconds,
            'method': 'CALLBACK',
            'error': null,
          };
        });
      });
    }).catchError((error) {
      stopwatch.stop();
      print('🟡 CALLBACK ERROR: $error');
      return {
        'success': false,
        'error': error.toString(),
        'time': stopwatch.elapsedMilliseconds,
        'method': 'CALLBACK',
      };
    });
  }
}