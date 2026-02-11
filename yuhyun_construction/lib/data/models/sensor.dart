import 'package:yuhyun_construction/core/utils/status_helper.dart';

/// 센서(장비) 모델
class Sensor {
  const Sensor({
    required this.id,
    required this.name,
    this.projectId,
    this.description,
    this.status = DataStatus.normal,
    this.lastValue,
    this.lastUpdated,
  });

  final String id;
  final String name;
  final String? projectId;
  final String? description;
  final DataStatus status;
  final double? lastValue;
  final DateTime? lastUpdated;

  factory Sensor.fromJson(Map<String, dynamic> json) {
    return Sensor(
      id: json['id'] as String,
      name: json['name'] as String,
      projectId: json['projectId'] as String?,
      description: json['description'] as String?,
      status: StatusHelper.parseStatus(json['status']),
      lastValue: (json['lastValue'] as num?)?.toDouble(),
      lastUpdated: json['lastUpdated'] != null
          ? DateTime.tryParse(json['lastUpdated'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'projectId': projectId,
        'description': description,
        'status': status.name,
        'lastValue': lastValue,
        'lastUpdated': lastUpdated?.toIso8601String(),
      };
}
