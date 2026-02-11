import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yuhyun_construction/app_providers.dart';
import 'package:yuhyun_construction/data/models/sensor.dart';
import 'package:yuhyun_construction/data/models/sensor_data.dart';

final dashboardSensorsProvider = FutureProvider.autoDispose<List<Sensor>>((ref) async {
  final repo = ref.watch(sensorRepositoryProvider);
  try {
    return await repo.getSensors();
  } catch (_) {
    return [];
  }
});

final dashboardRecentDataProvider = FutureProvider.autoDispose<List<SensorData>>((ref) async {
  final repo = ref.watch(sensorRepositoryProvider);
  try {
    return await repo.getRecentData(limit: 20);
  } catch (_) {
    return [];
  }
});
