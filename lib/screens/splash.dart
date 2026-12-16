import 'package:flutter/material.dart';

import '../main.dart';
import '../theme.dart';

/// First screen: project title, university and supervisor, with a Next button.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// Fades and slides a child in during [start]..[end] of the animation.
  Widget _reveal(double start, double end, Widget child) {
    final a = CurvedAnimation(parent: _c, curve: Interval(start, end, curve: Curves.easeOutCubic));
    return FadeTransition(
      opacity: a,
      child: SlideTransition(position: Tween(begin: const Offset(0, .15), end: Offset.zero).animate(a), child: child),
    );
  }

  void _next() {
    Navigator.of(context).pushReplacement(PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 500),
      pageBuilder: (_, _, _) => const HomeScreen(),
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 700;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF061F4D), AppColors.blue, Color(0xFF1E5BC6)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: Stack(children: [
          Positioned(right: -80, top: -60, child: _circle(260, .06)),
          Positioned(left: -70, bottom: -90, child: _circle(240, .05)),
          Positioned(right: 40, bottom: 140, child: _circle(70, .05)),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    // Animated logo
                    ScaleTransition(
                      scale: CurvedAnimation(parent: _c, curve: const Interval(0, .45, curve: Curves.elasticOut)),
                      child: Container(
                        width: wide ? 120 : 100,
                        height: wide ? 120 : 100,
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [BoxShadow(color: AppColors.gold.withValues(alpha: .4), blurRadius: 30, spreadRadius: 2)],
                        ),
                        child: Icon(Icons.shield_rounded, size: wide ? 70 : 58, color: AppColors.blue),
                      ),
                    ),
                    const SizedBox(height: 30),
                    _reveal(.2, .55, Text(
                      'AI, Privacy and\nData Ownership',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: wide ? 44 : 32, height: 1.12, fontWeight: FontWeight.w900),
                    )),
                    const SizedBox(height: 14),
                    _reveal(.3, .65, Container(width: 60, height: 4, decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(4)))),
                    const SizedBox(height: 26),
                    _reveal(.4, .75, _infoTile(Icons.school_rounded, 'Superior University', 'Pasrur Campus')),
                    const SizedBox(height: 12),
                    _reveal(.5, .85, _infoTile(Icons.person_rounded, 'Professor Wahab Waris', 'Software Engineering (SE) · Supervisor')),
                    const SizedBox(height: 12),
                    _reveal(.6, .95, _infoTile(Icons.groups_rounded, 'Group F', 'Session 2024 – 2026')),
                    const SizedBox(height: 34),
                    _reveal(.75, 1, SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.gold,
                          foregroundColor: AppColors.ink,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: _next,
                        child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Text('Next', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_rounded),
                        ]),
                      ),
                    )),
                    const SizedBox(height: 14),
                    _reveal(.8, 1, Text('Interactive presentation demo',
                        style: TextStyle(color: Colors.white.withValues(alpha: .6), fontSize: 13))),
                  ]),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _infoTile(IconData icon, String title, String subtitle) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .09),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: .14)),
        ),
        child: Row(children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(color: AppColors.gold.withValues(alpha: .18), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppColors.gold, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 16.5, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(subtitle, style: TextStyle(color: Colors.white.withValues(alpha: .7), fontSize: 13)),
            ]),
          ),
        ]),
      );

  Widget _circle(double size, double alpha) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: alpha)),
      );
}
