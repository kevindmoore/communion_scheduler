import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../router/app_router.gr.dart';

const _kOnboardingDoneKey = 'onboarding_done';

/// Call once on app startup. Returns true if the user has already seen onboarding.
Future<bool> hasSeenOnboarding() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(_kOnboardingDoneKey) ?? false;
}

Future<void> _markOnboardingDone() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool(_kOnboardingDoneKey, true);
}

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class _OnboardingPage {
  const _OnboardingPage({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.bullets,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> bullets;
  final Color color;
}

const _pages = [
  _OnboardingPage(
    icon: Icons.church,
    title: 'Welcome to\nCommunion Scheduler',
    subtitle: 'Effortlessly coordinate communion servers across your church services.',
    bullets: [
      'Schedules upcoming communion dates automatically',
      'Tracks assignment status per service',
      'Detects scheduling conflicts instantly',
    ],
    color: Color(0xFF4A2FBE),
  ),
  _OnboardingPage(
    icon: Icons.people_alt_outlined,
    title: 'Build Your\nVolunteer Roster',
    subtitle: 'Add everyone who can serve communion and keep their info up to date.',
    bullets: [
      'Add name, phone & email for each volunteer',
      'Mark volunteers active or inactive',
      'Search the roster instantly',
    ],
    color: Color(0xFF7B3F9E),
  ),
  _OnboardingPage(
    icon: Icons.settings_outlined,
    title: 'Configure\nServices & Positions',
    subtitle: 'Set up your service times and define every serving position in the building.',
    bullets: [
      'Add or remove services (8AM, 9:45AM, 11:30AM…)',
      'Create positions per section (Stage, Floor, Rear…)',
      'Edit or delete any time from Settings',
    ],
    color: Color(0xFF1A6E74),
  ),
  _OnboardingPage(
    icon: Icons.calendar_today_outlined,
    title: 'Schedule &\nAssign Servers',
    subtitle: 'Tap any upcoming communion date to assign volunteers to open positions.',
    bullets: [
      'See filled vs. total positions at a glance',
      'Conflict detection — no double-booking',
      'Clear a full day\'s schedule in one tap',
    ],
    color: Color(0xFF8B6914),
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

@RoutePage()
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _current = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_current < _pages.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      _finish();
    }
  }

  void _skip() => _finish();

  Future<void> _finish() async {
    await _markOnboardingDone();
    if (mounted) {
      context.router.replace(const MainShellRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A0A2E),
      body: Stack(
        children: [
          // Background gradient that animates with page
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topCenter,
                radius: 1.5,
                colors: [_pages[_current].color.withValues(alpha: 0.4), const Color(0xFF1A0A2E)],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Skip button
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 12, 20, 0),
                    child:
                        _current < _pages.length - 1
                            ? TextButton(
                              onPressed: _skip,
                              child: Text(
                                'Skip',
                                style: GoogleFonts.inter(color: Colors.white38, fontSize: 14),
                              ),
                            )
                            : const SizedBox(height: 40),
                  ),
                ),

                // Pages
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _pages.length,
                    onPageChanged: (i) => setState(() => _current = i),
                    itemBuilder: (_, i) => _PageContent(page: _pages[i]),
                  ),
                ),

                // Dots + button
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                  child: Column(
                    children: [
                      // Dot indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _pages.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: i == _current ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: i == _current ? const Color(0xFFD4AF37) : Colors.white24,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // CTA button
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: _next,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD4AF37),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 4,
                          ),
                          child: Text(
                            _current < _pages.length - 1 ? 'Next' : 'Get Started',
                            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page content widget
// ---------------------------------------------------------------------------

class _PageContent extends StatelessWidget {
  const _PageContent({required this.page});
  final _OnboardingPage page;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon with glowing circle
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: page.color.withValues(alpha: 0.15),
                border: Border.all(color: page.color.withValues(alpha: 0.4), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: page.color.withValues(alpha: 0.3),
                    blurRadius: 32,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Icon(page.icon, color: const Color(0xFFD4AF37), size: 44),
            ),
          ),
          const SizedBox(height: 36),

          // Title
          Text(
            page.title,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),

          // Subtitle
          Text(
            page.subtitle,
            style: GoogleFonts.inter(color: Colors.white60, fontSize: 15, height: 1.5),
          ),
          const SizedBox(height: 28),

          // Bullet points
          ...page.bullets.map(
            (b) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Color(0xFFD4AF37),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      b,
                      style: GoogleFonts.inter(color: Colors.white70, fontSize: 14, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
