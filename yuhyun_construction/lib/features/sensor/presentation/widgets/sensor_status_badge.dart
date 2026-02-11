import 'package:flutter/material.dart';
import 'package:yuhyun_construction/core/theme/app_theme.dart';
import 'package:yuhyun_construction/core/utils/status_helper.dart';
import 'package:yuhyun_construction/data/models/sensor.dart';

class SensorStatusBadge extends StatelessWidget {
  const SensorStatusBadge({
    super.key,
    required this.sensor,
    this.size = 20,
  });

  final Sensor sensor;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getStatusColor(sensor.status);
    final label = StatusHelper.getStatusLabel(sensor.status);

    return Tooltip(
      message: label,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: size * 0.6,
          vertical: size * 0.3,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(size * 0.5),
          border: Border.all(color: color, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: size * 0.5,
              height: size * 0.5,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: size * 0.5),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: size * 0.7,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
