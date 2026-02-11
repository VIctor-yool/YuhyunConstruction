import '../models/sensor.dart';
import '../models/sensor_data.dart';
import '../services/api_service.dart';

/// 센서 데이터 관련 저장소
class SensorRepository {
  SensorRepository({required ApiService apiService}) : _api = apiService;

  final ApiService _api;

  Future<List<Sensor>> getSensors({String? projectId}) async {
    final query = projectId != null ? '?projectId=$projectId' : '';
    final response = await _api.dio.get('/sensors$query');
    final list = response.data as List<dynamic>? ?? [];
    return list
        .map((e) => Sensor.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Sensor> getSensorById(String id) async {
    final response = await _api.dio.get('/sensors/$id');
    return Sensor.fromJson(response.data as Map<String, dynamic>);
  }

  Future<List<SensorData>> getSensorData(String sensorId, {int limit = 50}) async {
    final response = await _api.dio.get(
      '/sensors/$sensorId/data',
      queryParameters: {'limit': limit},
    );
    final list = response.data as List<dynamic>? ?? [];
    return list
        .map((e) => SensorData.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<SensorData>> getRecentData({String? projectId, int limit = 20}) async {
    final query = projectId != null ? '?projectId=$projectId' : '';
    final response = await _api.dio.get('/sensors/data/recent$query');
    final list = response.data as List<dynamic>? ?? [];
    return list
        .map((e) => SensorData.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
