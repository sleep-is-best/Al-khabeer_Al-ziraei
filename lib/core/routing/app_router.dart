import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/presentation/onboarding_page.dart';
import '../../features/assistant/presentation/assistant_page.dart';
import '../../features/diagnosis/presentation/diagnose_page.dart';
import '../../features/history/presentation/history_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/library/presentation/library_page.dart';
import '../../features/settings/presentation/settings_page.dart';
import '../../features/admin/presentation/admin_dashboard.dart';
import '../../features/admin/presentation/add_plant_page.dart';
import '../../features/admin/presentation/add_disease_page.dart';
import '../../features/admin/presentation/add_treatment_page.dart';
import '../../features/admin/presentation/add_prevention_page.dart';
import '../../features/admin/presentation/disease_details_admin_page.dart';
import '../../features/admin/presentation/add_medicine_page.dart';
import '../../features/admin/presentation/manage_content_page.dart';
import '../preferences/app_preferences.dart';
import '../widgets/app_shell.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final prefs = ref.watch(appPreferencesProvider);
  
  return GoRouter(
    initialLocation: prefs.isOnboardingCompleted ? AppRoutes.home : AppRoutes.onboarding,
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(location: state.uri.path, child: child);
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: HomePage()),
          ),
          GoRoute(
            path: AppRoutes.diagnose,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: DiagnosePage()),
          ),
          GoRoute(
            path: AppRoutes.library,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: LibraryPage()),
          ),
          GoRoute(
            path: AppRoutes.history,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: HistoryPage()),
          ),
          GoRoute(
            path: AppRoutes.assistant,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AssistantPage()),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsPage(),
      ),
      GoRoute(
        path: AppRoutes.admin,
        builder: (context, state) => const AdminDashboard(),
        routes: [
          GoRoute(
            path: 'add-plant', // This makes it /admin/add-plant
            builder: (context, state) => const AddPlantPage(),
          ),
          GoRoute(
            path: 'add-disease', // This makes it /admin/add-disease
            builder: (context, state) => const AddDiseasePage(),
          ),
          GoRoute(
            path: 'add-treatment',
            builder: (context, state) => const AddTreatmentPage(),
          ),
          GoRoute(
            path: 'add-prevention',
            builder: (context, state) => const AddPreventionPage(),
          ),
          GoRoute(
            path: 'disease-details/:id',
            builder: (context, state) => DiseaseDetailsAdminPage(diseaseId: state.pathParameters['id']!),
          ),
          GoRoute(
            path: 'add-medicine',
            builder: (context, state) => const AddMedicinePage(),
          ),
          GoRoute(
            path: 'manage/:type',
            builder: (context, state) => ManageContentPage(type: state.pathParameters['type']!),
          ),
        ],
      ),
    ],
  );
});
