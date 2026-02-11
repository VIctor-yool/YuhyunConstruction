/// 센서 데이터 상태 (정상/경고/위험)
enum DataStatus {
  normal,
  warning,
  danger,
}

/// 임계값 기반 상태 판별 유틸
class StatusHelper {
  StatusHelper._();

  /// 수치 기반 상태 판별
  /// [value] 현재 값
  /// [warningThreshold] 경고 임계값 (이 값 이상이면 경고)
  /// [dangerThreshold] 위험 임계값 (이 값 이상이면 위험)
  /// [invert] true면 값이 낮을수록 위험 (예: 배터리 잔량)
  static DataStatus getStatus({
    required double value,
    required double warningThreshold,
    required double dangerThreshold,
    bool invert = false,
  }) {
    if (invert) {
      if (value <= dangerThreshold) return DataStatus.danger;
      if (value <= warningThreshold) return DataStatus.warning;
      return DataStatus.normal;
    } else {
      if (value >= dangerThreshold) return DataStatus.danger;
      if (value >= warningThreshold) return DataStatus.warning;
      return DataStatus.normal;
    }
  }

  static String getStatusLabel(DataStatus status) {
    switch (status) {
      case DataStatus.normal:
        return '정상';
      case DataStatus.warning:
        return '경고';
      case DataStatus.danger:
        return '위험';
    }
  }

  static DataStatus parseStatus(dynamic value) {
    if (value == null) return DataStatus.normal;
    final s = value.toString().toLowerCase();
    if (s == 'danger' || s == '위험') return DataStatus.danger;
    if (s == 'warning' || s == '경고') return DataStatus.warning;
    return DataStatus.normal;
  }
}
