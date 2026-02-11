import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yuhyun_construction/app_providers.dart';
import 'package:yuhyun_construction/data/models/project.dart';

final selectedProjectIdProvider = StateProvider<String?>((ref) => null);

final projectsListProvider = FutureProvider.autoDispose<List<Project>>((ref) async {
  final repo = ref.watch(projectRepositoryProvider);
  try {
    return await repo.getProjects();
  } catch (_) {
    return [];
  }
});
