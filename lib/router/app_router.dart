import 'package:auto_route/auto_route.dart';

import 'app_router.gr.dart';

/// Redirects users who have already completed onboarding directly to the shell.
class OnboardingGuard extends AutoRouteGuard {
  const OnboardingGuard({required this.onboardingDone});
  final bool onboardingDone;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (onboardingDone) {
      router.replaceAll([const MainShellRoute()]);
    } else {
      resolver.next();
    }
  }
}

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  AppRouter({this.onboardingDone = false});
  final bool onboardingDone;

  @override
  List<AutoRoute> get routes => [
    // Onboarding — shown once, then guard redirects to shell
    AutoRoute(
      page: OnboardingRoute.page,
      initial: true,
      guards: [OnboardingGuard(onboardingDone: onboardingDone)],
    ),

    // Main shell with bottom tabs
    AutoRoute(
      page: MainShellRoute.page,
      children: [
        AutoRoute(page: VolunteersRoute.page, initial: true),
        AutoRoute(page: ServicesRoute.page),
        AutoRoute(page: HomeRoute.page),
        AutoRoute(page: SettingsRoute.page),
      ],
    ),

    // Full-screen routes pushed on top of the shell
    AutoRoute(page: EditVolunteerRoute.page),
    AutoRoute(page: ScheduleRoute.page),
    AutoRoute(page: AssignVolunteerRoute.page),
    AutoRoute(page: EditServiceRoute.page),
    AutoRoute(page: EditPositionRoute.page),
    AutoRoute(page: FloorPlanSetupRoute.page),
  ];
}
