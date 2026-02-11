import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yuhyun_construction/app_providers.dart';
import 'package:yuhyun_construction/data/models/sensor.dart';
import 'package:yuhyun_construction/data/models/sensor_data.dart';

final sensorDetailProvider = FutureProvider.autoDispose.family<Sensor, String>((ref, sensorId) async {
  final repo = ref.watch(sensorRepositoryProvider);
  return repo.getSensorById(sensorId);
});

final sensorDataProvider = FutureProvider.autoDispose.family<List<SensorData>, String>((ref, sensorId) async {
  final repo = ref.watch(sensorRepositoryProvider);
  return repo.getSensorData(sensorId, limit: 50);
});
