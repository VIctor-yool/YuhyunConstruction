import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yuhyun_construction/core/constants/app_strings.dart';
import 'package:yuhyun_construction/features/auth/auth_provider.dart';
import '../dashboard_provider.dart';
import 'widgets/status_card.dart';
import 'widgets/recent_records_list.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sensorsAsync = ref.watch(dashboardSensorsProvider);
    final recentDataAsync = ref.watch(dashboardRecentDataProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.folder_outlined),
            onPressed: () => context.push('/projects'),
            tooltip: AppStrings.project,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authStateProvider.notifier).logout();
              if (context.mounted) context.go('/login');
            },
            tooltip: AppStrings.logout,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(dashboardSensorsProvider);
          ref.invalidate(dashboardRecentDataProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.sensorStatus,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              sensorsAsync.when(
                data: (sensors) {
                  if (sensors.isEmpty) {
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Center(
                          child: Text(
                            AppStrings.noSensors,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                                ),
                          ),
                        ),
                      ),
                    );
                  }
                  return Column(
                    children: sensors.map((s) => StatusCard(sensor: s)).toList(),
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      AppStrings.loadError,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                AppStrings.recentRecords,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              recentDataAsync.when(
                data: (records) => RecentRecordsList(records: records),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      AppStrings.recordsLoadError,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.error,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
