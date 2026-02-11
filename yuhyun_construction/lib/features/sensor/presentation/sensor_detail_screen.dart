import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yuhyun_construction/core/constants/app_strings.dart';
import '../sensor_provider.dart';
import 'widgets/sensor_status_badge.dart';
import 'widgets/sensor_chart.dart';

class SensorDetailScreen extends ConsumerWidget {
  const SensorDetailScreen({
    super.key,
    required this.sensorId,
  });

  final String sensorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sensorAsync = ref.watch(sensorDetailProvider(sensorId));
    final dataAsync = ref.watch(sensorDataProvider(sensorId));

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.sensorDetail),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: sensorAsync.when(
        data: (sensor) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(sensorDetailProvider(sensorId));
            ref.invalidate(sensorDataProvider(sensorId));
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        sensor.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    SensorStatusBadge(sensor: sensor),
                  ],
                ),
                if (sensor.description != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    sensor.description!,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
                if (sensor.lastValue != null) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Text(
                            AppStrings.currentValue,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(width: 16),
                          Text(
                            sensor.lastValue!.toStringAsFixed(1),
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 24),
                Text(
                  AppStrings.dataTrend,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                dataAsync.when(
                  data: (data) => SensorChart(data: data),
                  loading: () => const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (error, _) => const SizedBox(
                    height: 200,
                    child: Center(child: Text(AppStrings.chartDataLoadError)),
                  ),
                ),
              ],
            ),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 48, color: Theme.of(context).colorScheme.error),
                const SizedBox(height: 16),
                Text(
                  AppStrings.sensorLoadError,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                const SizedBox(height: 8),
                Text('$e', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
