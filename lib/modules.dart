import 'package:flutter/material.dart';

import 'screens/ai_profile.dart';
import 'screens/data_journey.dart';
import 'screens/permission_trap.dart';
import 'screens/quiz.dart';
import 'screens/scam_simulator.dart';
import 'screens/trust_builder.dart';

class ModuleInfo {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget Function() builder;
  const ModuleInfo(this.title, this.subtitle, this.icon, this.color, this.builder);
}

/// The six demo modules, in presentation order.
final List<ModuleInfo> modules = [
  ModuleInfo('Data Journey', 'Follow your data through 6 stages', Icons.route_rounded, const Color(0xFF1565C0), () => const DataJourneyScreen()),
  ModuleInfo('Permission Trap', 'Install a "free" torch app', Icons.flashlight_on_rounded, const Color(0xFFE65100), () => const PermissionTrapScreen()),
  ModuleInfo('What AI Knows', 'Watch AI build your profile', Icons.psychology_rounded, const Color(0xFF6A1B9A), () => const AiProfileScreen()),
  ModuleInfo('Scam Simulator', 'Spot OTP & deepfake scams', Icons.phishing_rounded, const Color(0xFFC62828), () => const ScamSimulatorScreen()),
  ModuleInfo('Build Trust', 'Fix a company with the 5 T\'s', Icons.verified_user_rounded, const Color(0xFF2E7D32), () => const TrustBuilderScreen()),
  ModuleInfo('Privacy Quiz', 'Test the audience', Icons.quiz_rounded, const Color(0xFF00838F), () => const QuizScreen()),
];
