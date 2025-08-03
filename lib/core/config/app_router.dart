import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pulse_hr_project/features/home/presentation/UI/home_screen.dart';

import '../../features/auth/presentation/UI/login_screen.dart';
import '../../features/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: 'splashscreen',
      builder: (BuildContext context, GoRouterState state) =>
          const SplashScreen(),
    ),

    GoRoute(
      path: '/login',
      name: 'login',
      builder: (BuildContext context, GoRouterState state) => LoginScreen(),
    ),

    GoRoute(
      path: '/home',
      name: 'home',
      builder: (BuildContext context, GoRouterState state) =>
          const HomeScreen(),
    ),

    // Add more GoRoutes here
  ],
);
