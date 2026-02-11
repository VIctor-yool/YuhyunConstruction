import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:yuhyun_construction/core/constants/app_strings.dart';
import 'package:yuhyun_construction/core/theme/app_theme.dart';
import 'package:yuhyun_construction/core/utils/status_helper.dart';
import 'package:yuhyun_construction/data/models/sensor_data.dart';

class RecentRecordsList extends StatelessWidget {
  const RecentRecordsList({
    super.key,
    required this.records,
  });

  final List<SensorData> records;

  @override
  Widget build(BuildContext context) {
    if (records.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: Text(
              AppStrings.noRecords,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
        ),
      );
    }

    return Card(
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: records.length,
        separatorBuilder: (BuildContext context, int index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final record = records[index];
          final color = AppTheme.getStatusColor(record.status);
          final label = StatusHelper.getStatusLabel(record.status);

          return ListTile(
            leading: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            title: Text('센서 ${record.sensorId}'),
            subtitle: Text(
              '${record.value.toStringAsFixed(1)} ${record.unit ?? ''} · $label',
            ),
            trailing: Text(
              _formatDate(record.timestamp),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            onTap: () => context.push('/sensors/${record.sensorId}'),
          );
        },
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.month}/${dt.day} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
