import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screen/create_new_password_screen/create_new_password_screen.dart';
import '../screen/forgot_password/forgot_password_screen.dart';
import '../screen/login_screen/login_screen.dart';
import '../screen/onboarding_screen/onboarding_screen.dart';
import '../screen/registration/registration_step1_screen.dart';
import '../screen/registration/registration_step2_screen.dart';
import '../screen/registration/registration_step3_screen.dart';
import '../screen/registration/registration_step4_screen.dart';
import '../screen/splash_screen/splash_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String splashScreen = '/splash-screen';
  static const String onboardingScreen = '/onboarding-screen';
  static const String loginScreen = '/login-screen';
  static const String registrationStep1Screen = '/registration-step1';
  static const String registrationStep2Screen = '/registration-step2';
  static const String registrationStep3Screen = '/registration-step3';
  static const String registrationStep4Screen = '/registration-step4';
  static const String forgotPasswordScreen = '/forgot-password';
  static const String createNewPasswordScreen = '/create-new-password';
}

PageRouteTransition _slideTransition(Widget child, GoRouterState state) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 320),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return SlideTransition(
        position: Tween<Offset>(begin: const Offset(1.0, 0), end: Offset.zero)
            .animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
        ),
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  );
}

typedef PageRouteTransition = CustomTransitionPage;

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.initial,
  routes: [
    GoRoute(
      path: AppRoutes.initial,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionDuration: const Duration(milliseconds: 280),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.splashScreen,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionDuration: const Duration(milliseconds: 280),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.onboardingScreen,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const OnboardingScreen(),
        transitionDuration: const Duration(milliseconds: 320),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position:
            Tween<Offset>(
              begin: const Offset(1.0, 0),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
            ),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.loginScreen,
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const LoginScreen(),
        transitionDuration: const Duration(milliseconds: 320),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return SlideTransition(
            position:
            Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
            ),
            child: FadeTransition(opacity: animation, child: child),
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.registrationStep1Screen,
      pageBuilder: (context, state) =>
          _slideTransition(const RegistrationStep1Screen(), state),
    ),
    GoRoute(
      path: AppRoutes.registrationStep2Screen,
      pageBuilder: (context, state) =>
          _slideTransition(const RegistrationStep2Screen(), state),
    ),
    GoRoute(
      path: AppRoutes.registrationStep3Screen,
      pageBuilder: (context, state) =>
          _slideTransition(const RegistrationStep3Screen(), state),
    ),
    GoRoute(
      path: AppRoutes.registrationStep4Screen,
      pageBuilder: (context, state) =>
          _slideTransition(const RegistrationStep4Screen(), state),
    ),
    GoRoute(
      path: AppRoutes.forgotPasswordScreen,
      pageBuilder: (context, state) =>
          _slideTransition(const ForgotPasswordScreen(), state),
    ),
    GoRoute(
      path: AppRoutes.createNewPasswordScreen,
      pageBuilder: (context, state) =>
          _slideTransition(const CreateNewPasswordScreen(), state),
    ),
  ],
);
