import 'package:flutter/material.dart';

import 'modules.dart';
import 'screens/about.dart';
import 'screens/splash.dart';
import 'theme.dart';
import 'widgets.dart';

void main() => runApp(const PrivacyGuardApp());

class PrivacyGuardApp extends StatelessWidget {
  const PrivacyGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Privacy Guard – Group F',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const SplashScreen(),
    );
  }
}

const double _maxContent = 1100;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, int i) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => modules[i].builder()));

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final columns = width < 560 ? 2 : 3;
    final pad = responsivePadding(width, _maxContent);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _Hero(
              wide: width >= 820,
              onStart: () => _open(context, 0),
              onAbout: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen())),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(pad.left, 26, pad.right, 6),
            sliver: SliverToBoxAdapter(
              child: Row(children: [
                const Expanded(
                  child: Text('Explore the demo', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: AppColors.ink)),
                ),
                Text('${modules.length} modules', style: const TextStyle(color: Colors.black45, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(pad.left, 10, pad.right, 8),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                mainAxisExtent: width < 380 ? 196 : 186,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) => _ModuleCard(module: modules[i], index: i + 1, onTap: () => _open(context, i)),
                childCount: modules.length,
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(pad.left, 10, pad.right, 32),
            sliver: const SliverToBoxAdapter(
              child: Column(children: [
                InfoBox(
                  color: AppColors.green,
                  icon: Icons.lock_rounded,
                  title: 'This app collects nothing',
                  text: 'Everything is a simulation. No real permission is requested, nothing is saved and nothing is sent to the internet.',
                ),
                SizedBox(height: 18),
                Text('Superior University Pasrur · Group F · Supervisor: Professor Wahab Waris (SE)',
                    textAlign: TextAlign.center, style: TextStyle(color: Colors.black45, fontSize: 12.5)),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final bool wide;
  final VoidCallback onStart;
  final VoidCallback onAbout;
  const _Hero({required this.wide, required this.onStart, required this.onAbout});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final pad = responsivePadding(width, _maxContent);

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: Colors.white.withValues(alpha: .12), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
          child: const Text('GROUP F · SUPERIOR UNIVERSITY PASRUR',
              style: TextStyle(color: Colors.white, fontSize: 11.5, letterSpacing: 1.1, fontWeight: FontWeight.w700)),
        ),
        const SizedBox(height: 16),
        Text('AI, Privacy and\nData Ownership',
            style: TextStyle(color: Colors.white, fontSize: wide ? 44 : 30, height: 1.1, fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),
        Text('What happens to your personal data when you use AI apps – and how can organisations protect it and build trust?',
            style: TextStyle(color: Colors.white.withValues(alpha: .82), fontSize: wide ? 17 : 14.5, height: 1.45)),
        const SizedBox(height: 22),
        Wrap(spacing: 10, runSpacing: 10, children: [
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: AppColors.gold, foregroundColor: AppColors.ink, padding: const EdgeInsets.symmetric(horizontal: 22)),
            onPressed: onStart,
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Start the demo'),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white54), padding: const EdgeInsets.symmetric(horizontal: 18)),
            onPressed: onAbout,
            icon: const Icon(Icons.info_outline_rounded),
            label: const Text('About'),
          ),
        ]),
      ],
    );

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF082C6B), AppColors.blue, Color(0xFF1E5BC6)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(children: [
        Positioned(right: -60, top: -40, child: _circle(220, .07)),
        Positioned(left: -40, bottom: -70, child: _circle(180, .05)),
        Padding(
          padding: EdgeInsets.fromLTRB(pad.left, MediaQuery.paddingOf(context).top + 22, pad.right, 30),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.shield_rounded, color: AppColors.blue, size: 22),
              ),
              const SizedBox(width: 10),
              const Text('Privacy Guard', style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 22),
            if (wide)
              Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Expanded(flex: 3, child: text),
                const SizedBox(width: 30),
                const Expanded(flex: 2, child: _HeroStats()),
              ])
            else ...[
              text,
              const SizedBox(height: 22),
              const _HeroStats(),
            ],
          ]),
        ),
      ]),
    );
  }

  Widget _circle(double size, double alpha) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: alpha)),
      );
}

class _HeroStats extends StatelessWidget {
  const _HeroStats();

  @override
  Widget build(BuildContext context) {
    Widget stat(IconData icon, String big, String small) => Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: .1), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white12)),
            child: Column(children: [
              Icon(icon, color: AppColors.gold, size: 22),
              const SizedBox(height: 6),
              Text(big, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
              Text(small, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 11.5)),
            ]),
          ),
        );
    return Row(children: [
      stat(Icons.apps_rounded, '6', 'interactive\nmodules'),
      const SizedBox(width: 10),
      stat(Icons.wifi_off_rounded, '100%', 'offline &\nprivate'),
      const SizedBox(width: 10),
      stat(Icons.groups_rounded, 'Live', 'audience\nactivities'),
    ]);
  }
}

class _ModuleCard extends StatefulWidget {
  final ModuleInfo module;
  final int index;
  final VoidCallback onTap;
  const _ModuleCard({required this.module, required this.index, required this.onTap});

  @override
  State<_ModuleCard> createState() => _ModuleCardState();
}

class _ModuleCardState extends State<_ModuleCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final m = widget.module;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _hover ? m.color.withValues(alpha: .5) : const Color(0x11000000)),
          boxShadow: [BoxShadow(color: m.color.withValues(alpha: _hover ? .18 : .07), blurRadius: _hover ? 22 : 14, offset: const Offset(0, 6))],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [m.color, darken(m.color)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(m.icon, color: Colors.white, size: 26),
                  ),
                  const Spacer(),
                  Text('0${widget.index}', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: m.color.withValues(alpha: .22))),
                ]),
                const Spacer(),
                Text(m.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.ink)),
                const SizedBox(height: 3),
                Text(m.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12.5, color: Colors.black54, height: 1.3)),
                const SizedBox(height: 8),
                Row(children: [
                  Text('Open', style: TextStyle(color: m.color, fontWeight: FontWeight.w800, fontSize: 13)),
                  const SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, size: 16, color: m.color),
                ]),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
