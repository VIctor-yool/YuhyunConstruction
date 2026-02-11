import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yuhyun_construction/data/repositories/project_repository.dart';
import 'package:yuhyun_construction/data/repositories/sensor_repository.dart';
import 'package:yuhyun_construction/features/auth/auth_provider.dart';

/// 재사용 가능한 저장소 프로바이더
final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  return ProjectRepository(apiService: ref.watch(apiServiceProvider));
});

final sensorRepositoryProvider = Provider<SensorRepository>((ref) {
  return SensorRepository(apiService: ref.watch(apiServiceProvider));
});
