import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:yuhyun_construction/features/auth/auth_provider.dart';
import 'package:yuhyun_construction/features/auth/presentation/login_screen.dart';
import 'package:yuhyun_construction/features/dashboard/presentation/dashboard_screen.dart';
import 'package:yuhyun_construction/features/project/presentation/project_list_screen.dart';
import 'package:yuhyun_construction/features/sensor/presentation/sensor_detail_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isLoggingIn = state.matchedLocation == '/login';

      if (!isLoggedIn && !isLoggingIn) {
        return '/login';
      }
      if (isLoggedIn && isLoggingIn) {
        return '/';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/projects',
        builder: (context, state) => const ProjectListScreen(),
      ),
      GoRoute(
        path: '/sensors/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return SensorDetailScreen(sensorId: id);
        },
      ),
    ],
  );
});
