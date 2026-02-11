import 'package:flutter/material.dart';
import 'package:yuhyun_construction/core/utils/status_helper.dart';

/// 앱 테마 및 상태별 색상
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.dark,
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
    );
  }

  /// 상태별 색상 (정상/경고/위험)
  static Color getStatusColor(DataStatus status) {
    switch (status) {
      case DataStatus.normal:
        return Colors.green;
      case DataStatus.warning:
        return Colors.orange;
      case DataStatus.danger:
        return Colors.red;
    }
  }

  static Color get normalColor => getStatusColor(DataStatus.normal);
  static Color get warningColor => getStatusColor(DataStatus.warning);
  static Color get dangerColor => getStatusColor(DataStatus.danger);
}
