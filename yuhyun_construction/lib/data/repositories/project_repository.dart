import '../models/project.dart';
import '../services/api_service.dart';

/// 프로젝트 관련 저장소
class ProjectRepository {
  ProjectRepository({required ApiService apiService}) : _api = apiService;

  final ApiService _api;

  Future<List<Project>> getProjects() async {
    final response = await _api.dio.get('/projects');
    final list = response.data as List<dynamic>? ?? [];
    return list
        .map((e) => Project.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Project> getProjectById(String id) async {
    final response = await _api.dio.get('/projects/$id');
    return Project.fromJson(response.data as Map<String, dynamic>);
  }
}
