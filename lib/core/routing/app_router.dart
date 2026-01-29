import 'package:go_router/go_router.dart';
import 'package:test_project_tentwenty/features/dashboard/pages/dashboard_view.dart';
import 'package:test_project_tentwenty/features/movie/domain/entities/movie_entity.dart';
import 'package:test_project_tentwenty/features/movie/presentation/pages/movie_detail_view.dart';

class AppRouter {
  static const String dashboard = '/dashboard';
  static const String movieDetails = '/details';

  static final router = GoRouter(
    initialLocation: dashboard,
    routes: [
      GoRoute(
        path: dashboard,
        builder: (context, state) => const DashboardView(),
      ),
      GoRoute(
        path: movieDetails,
        builder: (context, state) {
          final extra = state.extra as Results;
          return MovieDetailView(movie: extra);
        }
      ),
    ],
  );
}