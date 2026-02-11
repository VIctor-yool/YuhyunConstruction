import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'project_list_screen.dart';

/// 프로젝트 선택 화면 (바텀시트 또는 풀스크린)
/// project_list_screen과 동일한 기능, 호출 방식을 다르게 할 수 있음
class ProjectSelectScreen extends ConsumerWidget {
  const ProjectSelectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const ProjectListScreen();
  }
}
