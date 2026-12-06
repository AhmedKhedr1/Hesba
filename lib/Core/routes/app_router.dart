import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hesba/Core/routes/app_routes.dart';
import 'package:hesba/features/Auth/presentation/providers/auth_dependencies.dart';
import 'package:hesba/features/Auth/presentation/views/login_view.dart';
import 'package:hesba/features/Auth/presentation/views/privacy_policy_view.dart';
import 'package:hesba/features/Auth/presentation/views/sign_up_view.dart';
import 'package:hesba/features/Auth/presentation/views/terms_and_conditions_view.dart';
import 'package:hesba/features/home/presentation/views/notification_view.dart';
import 'package:hesba/features/profile/presentation/views/profile_view.dart';
import 'package:hesba/features/transactions/data/models/transaction_model.dart';
import 'package:hesba/features/transactions/presentation/views/add_transaction_view.dart';
import 'package:hesba/features/home/presentation/views/home_view.dart';
import 'package:hesba/features/transactions/presentation/views/transaction_details_view.dart';
import 'package:hesba/features/transactions/presentation/views/transaction_view.dart';
import 'package:hesba/features/main/presentation/views/main_shell_view.dart';
import 'package:hesba/stats_view.dart';

const Set<String> _loggedOutOnlyRoutes = {AppRoutes.login, AppRoutes.signup};

const Set<String> _publicRoutes = {
  AppRoutes.termsAndConditions,
  AppRoutes.privacyPolicyView,
};

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.onDispose(refresh.dispose);

  ref.listen(authStateProvider, (previous, next) {
    if (!next.isLoading) FlutterNativeSplash.remove();
    refresh.value++;
  });

  final router = GoRouter(
    initialLocation: AppRoutes.login,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authStateProvider);
      if (auth.isLoading) return null;

      final isLoggedIn = auth.value != null;
      final location = state.matchedLocation;

      if (_publicRoutes.contains(location)) return null;

      if (!isLoggedIn && !_loggedOutOnlyRoutes.contains(location)) {
        return AppRoutes.login;
      }
      if (isLoggedIn && _loggedOutOnlyRoutes.contains(location)) {
        return AppRoutes.homeView;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignUpView(),
      ),

      GoRoute(
        path: AppRoutes.termsAndConditions,
        builder: (context, state) => const TermsAndConditionsView(),
      ),
      GoRoute(
        path: AppRoutes.privacyPolicyView,
        builder: (context, state) => const PrivacyPolicyView(),
      ),
      GoRoute(
        path: AppRoutes.notificationView,
        builder: (context, state) => const NotificationView(),
      ),
GoRoute(
  path: AppRoutes.transactionDetailsView,
  builder: (context, state) {
    final transactionModel =
        state.extra as TransactionModel;

    return TransactionDetailsView(
      transactionModel: transactionModel,
    );
  },
),

      GoRoute(
        path: AppRoutes.addTransactionView,
        pageBuilder: (context, state) => CustomTransitionPage<void>(
          key: state.pageKey,
          fullscreenDialog: true,
          child: const AddTransactionView(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(0, 1), // من تحت الشاشة
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: child,
            );
          },
        ),
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShellView(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.homeView,
                builder: (context, state) => const HomeView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.transactionView,
                builder: (context, state) => const TransactionView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.statsView,
                builder: (context, state) => const StatsView(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profileView,
                builder: (context, state) => const ProfileView(),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});
