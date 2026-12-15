import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/tour/presentation/screens/dashboard_screen.dart';
import '../../features/tour/presentation/screens/site_pickup_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dashboard',
    routes: [
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (context, state) => const DashboardScreen(),
        routes: [
          GoRoute(
            path: 'site/:siteId',
            name: 'sitePickup',
            builder: (context, state) {
              final siteId = state.pathParameters['siteId']!;
              return SitePickupScreen(siteId: siteId);
            },
          ),
        ],
      ),
    ],
  );
});