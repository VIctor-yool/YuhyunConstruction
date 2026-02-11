import 'package:yuhyun_construction/core/utils/status_helper.dart';

/// 센서 측정 데이터 모델
class SensorData {
  const SensorData({
    required this.id,
    required this.sensorId,
    required this.value,
    required this.timestamp,
    this.status = DataStatus.normal,
    this.unit,
  });

  final String id;
  final String sensorId;
  final double value;
  final DateTime timestamp;
  final DataStatus status;
  final String? unit;

  factory SensorData.fromJson(Map<String, dynamic> json) {
    return SensorData(
      id: json['id'] as String,
      sensorId: json['sensorId'] as String,
      value: (json['value'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      status: StatusHelper.parseStatus(json['status']),
      unit: json['unit'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'sensorId': sensorId,
        'value': value,
        'timestamp': timestamp.toIso8601String(),
        'status': status.name,
        'unit': unit,
      };
}
