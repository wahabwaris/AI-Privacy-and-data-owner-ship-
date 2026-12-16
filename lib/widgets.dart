import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'modules.dart';
import 'theme.dart';

Color darken(Color c, [double amount = .18]) {
  final hsl = HSLColor.fromColor(c);
  return hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0)).toColor();
}

/// Horizontal padding that keeps content in a centred column of [maxWidth]
/// on tablets and laptops while the whole screen stays scrollable.
EdgeInsets responsivePadding(double screenWidth, double maxWidth, {double top = 16, double bottom = 24}) {
  final side = math.max(16.0, (screenWidth - maxWidth) / 2);
  return EdgeInsets.fromLTRB(side, top, side, bottom);
}

/// Common page frame for every module: coloured app bar with progress,
/// centred responsive content and a "next module" bar.
class ModuleScaffold extends StatelessWidget {
  final int index;
  final List<Widget> children;
  final double maxWidth;
  const ModuleScaffold({super.key, required this.index, required this.children, this.maxWidth = 820});

  @override
  Widget build(BuildContext context) {
    final m = modules[index];
    final next = index + 1 < modules.length ? modules[index + 1] : null;
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: LinearGradient(colors: [m.color, darken(m.color)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        ),
        title: Row(children: [
          Icon(m.icon, size: 26),
          const SizedBox(width: 10),
          Flexible(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text('MODULE ${index + 1} OF ${modules.length}',
                  style: const TextStyle(fontSize: 11, letterSpacing: 1.2, color: Colors.white70, fontWeight: FontWeight.w700)),
              Text(m.title, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Colors.white)),
            ]),
          ),
        ]),
        actions: [
          IconButton(
            tooltip: 'Home',
            icon: const Icon(Icons.home_rounded),
            onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(value: (index + 1) / modules.length, minHeight: 4, color: AppColors.gold, backgroundColor: Colors.white24),
        ),
      ),
      body: ListView(padding: responsivePadding(width, maxWidth), children: children),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0x14000000)))),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: responsivePadding(width, maxWidth, top: 10, bottom: 10),
            child: SizedBox(
              height: 48,
              child: FilledButton.tonalIcon(
                style: FilledButton.styleFrom(
                  backgroundColor: (next?.color ?? AppColors.blue).withValues(alpha: .12),
                  foregroundColor: darken(next?.color ?? AppColors.blue, .05),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () {
                  if (next == null) {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  } else {
                    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => next.builder()));
                  }
                },
                icon: Icon(next == null ? Icons.home_rounded : Icons.arrow_forward_rounded),
                label: Text(next == null ? 'Finish – back to home' : 'Next: ${next.title}',
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Short intro line shown at the top of a module.
class ModuleIntro extends StatelessWidget {
  final String text;
  const ModuleIntro(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Text(text, style: const TextStyle(fontSize: 15, height: 1.45, color: Color(0xFF3A4356))),
      );
}

/// White rounded panel used across the app.
class Panel extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final Color? borderColor;
  const Panel({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.color, this.borderColor});

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: borderColor ?? const Color(0x11000000)),
          boxShadow: const [BoxShadow(color: Color(0x0F0B3D91), blurRadius: 16, offset: Offset(0, 6))],
        ),
        child: child,
      );
}
