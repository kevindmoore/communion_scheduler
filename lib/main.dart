import 'package:colorize_lumberdash/colorize_lumberdash.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lumberdash/lumberdash.dart';
import 'package:signals/signals.dart';

import 'core/settings/schedule_settings.dart';
import 'features/schedule/schedule_controller.dart';
import 'features/services/service_controller.dart';
import 'features/volunteers/volunteer_controller.dart';
import 'router/app_router.dart';
import 'screens/onboarding/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Never fetch fonts from the network — use only bundled assets.
  GoogleFonts.config.allowRuntimeFetching = false;

  // Suppress verbose signals observer output
  SignalsObserver.instance = null;

  // Set up logging
  putLumberdashToWork(withClients: [ColorizeLumberdash()]);

  // Show the app immediately so native splash → Flutter transition is instant.
  // Heavy DB work happens inside the widget while a loading screen is shown.
  runApp(const CommunionSchedulerApp());
}

class CommunionSchedulerApp extends StatefulWidget {
  const CommunionSchedulerApp({super.key});

  @override
  State<CommunionSchedulerApp> createState() => _CommunionSchedulerAppState();
}

class _CommunionSchedulerAppState extends State<CommunionSchedulerApp> {
  bool _ready = false;
  late AppRouter _router;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    logMessage('main: initializing');

    // These are fast SharedPreferences reads — fine to do first.
    final onboardingDone = await hasSeenOnboarding();
    await scheduleSettings.load();

    // Heavy DB work — runs while the loading screen is visible.
    await volunteerController.loadVolunteers();
    await serviceController.loadAll();
    await scheduleController.loadSchedules();

    logMessage('main: startup complete');
    _router = AppRouter(onboardingDone: onboardingDone);
    if (mounted) setState(() => _ready = true);
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(),
        home: _LoadingScreen(),
      );
    }
    return MaterialApp.router(
      title: 'Communion Scheduler',
      debugShowCheckedModeBanner: false,
      theme: _buildTheme(),
      routerConfig: _router.config(),
    );
  }

  ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF4A2FBE),
        brightness: Brightness.dark,
        primary: const Color(0xFF4A2FBE),
        secondary: const Color(0xFFD4AF37),
        surface: const Color(0xFF1A0A2E),
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF2D1B69),
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      scaffoldBackgroundColor: const Color(0xFF1A0A2E),
      tabBarTheme: const TabBarThemeData(
        indicatorColor: Color(0xFFD4AF37),
        labelColor: Color(0xFFD4AF37),
        unselectedLabelColor: Colors.white54,
      ),
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF1A0A2E),
      body: Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
        ),
      ),
    );
  }
}
