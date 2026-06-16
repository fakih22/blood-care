import 'package:go_router/go_router.dart';
import 'package:blood_care/screens/splash_screen.dart';
import 'package:blood_care/screens/login_screen.dart';
import 'package:blood_care/screens/dashboard_screen.dart';
import 'package:blood_care/screens/donor_finder_screen.dart';
import 'package:blood_care/screens/blood_request_screen.dart';
import 'package:blood_care/screens/donation_history_screen.dart';
import 'package:blood_care/screens/profile_screen.dart';
import 'package:blood_care/screens/main_layout.dart';
import 'package:blood_care/screens/digital_donor_card_screen.dart';
import 'package:blood_care/screens/blood_stock_screen.dart';
import 'package:blood_care/screens/emergency_sos_screen.dart';
import 'package:blood_care/screens/notification_screen.dart';
import 'package:blood_care/screens/settings_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '/digital-card',
      builder: (context, state) => const DigitalDonorCardScreen(),
    ),
    GoRoute(
      path: '/blood-stock',
      builder: (context, state) => const BloodStockScreen(),
    ),
    GoRoute(
      path: '/emergency-sos',
      builder: (context, state) => const EmergencySosScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainLayout(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashboardScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/donors',
              builder: (context, state) => const DonorFinderScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/requests',
              builder: (context, state) => const BloodRequestScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/history',
              builder: (context, state) => const DonationHistoryScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
