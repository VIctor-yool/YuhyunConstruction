import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yuhyun_construction/core/theme/app_theme.dart';
import 'package:yuhyun_construction/core/utils/status_helper.dart';
import 'package:yuhyun_construction/data/models/sensor.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({
    super.key,
    required this.sensor,
  });

  final Sensor sensor;

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getStatusColor(sensor.status);
    final label = StatusHelper.getStatusLabel(sensor.status);

    return Card(
      child: InkWell(
        onTap: () => context.push('/sensors/${sensor.id}'),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      sensor.name,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              if (sensor.lastValue != null) ...[
                const SizedBox(height: 8),
                Text(
                  '${sensor.lastValue!.toStringAsFixed(1)}${sensor.description ?? ''}',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ],
              if (sensor.lastUpdated != null) ...[
                const SizedBox(height: 4),
                Text(
                  '최종: ${_formatDate(sensor.lastUpdated!)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.month}/${dt.day} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
