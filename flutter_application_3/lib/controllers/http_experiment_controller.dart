import 'package:get/get.dart';
import '../services/api_service.dart';

class HttpExperimentController extends GetxController {
  final ApiService _apiService = ApiService();
  
  // Observable variables
  var isLoading = false.obs;
  var httpResult = Rxn<Map<String, dynamic>>();
  var dioResult = Rxn<Map<String, dynamic>>();
  var asyncResult = Rxn<Map<String, dynamic>>();
  var callbackResult = Rxn<Map<String, dynamic>>();
  
  // Test results tracking
  var testResults = <Map<String, dynamic>>[].obs;

  // ===== Test HTTP Library =====
  Future<void> testHttpLibrary() async {
    isLoading.value = true;
    httpResult.value = null;
    
    final result = await _apiService.fetchOrdersWithHttp();
    httpResult.value = result;
    
    testResults.add({
      'library': 'HTTP',
      'time': result['time'],
      'success': result['success'],
      'error': result['error'],
      'timestamp': DateTime.now(),
    });
    
    isLoading.value = false;
  }

  // ===== Test DIO Library =====
  Future<void> testDioLibrary() async {
    isLoading.value = true;
    dioResult.value = null;
    
    final result = await _apiService.fetchOrdersWithDio();
    dioResult.value = result;
    
    testResults.add({
      'library': 'DIO',
      'time': result['time'],
      'success': result['success'],
      'error': result['error'],
      'timestamp': DateTime.now(),
    });
    
    isLoading.value = false;
  }

  // ===== Test Both Libraries =====
  Future<void> compareLibraries() async {
    await testHttpLibrary();
    await Future.delayed(const Duration(milliseconds: 500));
    await testDioLibrary();
  }

  // ===== Test Async-Await =====
  Future<void> testAsyncAwait() async {
    isLoading.value = true;
    asyncResult.value = null;
    
    final result = await _apiService.fetchWeatherThenRecommendation();
    asyncResult.value = result;
    
    isLoading.value = false;
  }

  // ===== Test Callback Chaining =====
  Future<void> testCallback() async {
    isLoading.value = true;
    callbackResult.value = null;
    
    final result = await _apiService.fetchWeatherThenRecommendationCallback();
    callbackResult.value = result;
    
    isLoading.value = false;
  }

  // ===== Compare Async Methods =====
  Future<void> compareAsyncMethods() async {
    await testAsyncAwait();
    await Future.delayed(const Duration(milliseconds: 500));
    await testCallback();
  }

  // ===== Get Statistics =====
  Map<String, dynamic> getStatistics() {
    if (testResults.isEmpty) return {};
    
    final httpTests = testResults.where((t) => t['library'] == 'HTTP').toList();
    final dioTests = testResults.where((t) => t['library'] == 'DIO').toList();
    
    double getAverage(List<Map<String, dynamic>> tests) {
      if (tests.isEmpty) return 0;
      final sum = tests.fold<int>(0, (sum, test) => sum + (test['time'] as int));
      return sum / tests.length;
    }
    
    return {
      'httpAvg': getAverage(httpTests),
      'dioAvg': getAverage(dioTests),
      'httpSuccess': httpTests.where((t) => t['success']).length,
      'dioSuccess': dioTests.where((t) => t['success']).length,
      'httpTotal': httpTests.length,
      'dioTotal': dioTests.length,
    };
  }

  void clearResults() {
    testResults.clear();
    httpResult.value = null;
    dioResult.value = null;
    asyncResult.value = null;
    callbackResult.value = null;
  }
}