import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets.dart';

class _Practice {
  final String t;
  final String title;
  final String action;
  final IconData icon;
  final int points;
  const _Practice(this.t, this.title, this.action, this.icon, this.points);
}

const _practices = [
  _Practice('Transparency', 'Simple privacy notice', 'Tell customers in Urdu & English what data is collected and why.', Icons.visibility_rounded, 15),
  _Practice('Take only what is needed', 'No CNIC for small orders', 'Ask only for name, phone and delivery address.', Icons.filter_alt_rounded, 15),
  _Practice('Take only what is needed', 'Delete old records', 'Remove customer data older than 2 years.', Icons.auto_delete_rounded, 10),
  _Practice('Tight security', 'Two-step login + encryption', 'Protect the shop\'s laptop, Gmail and WhatsApp Business.', Icons.lock_rounded, 15),
  _Practice('Tight security', 'Train staff', 'Teach staff not to share customer lists or OTPs.', Icons.groups_rounded, 10),
  _Practice('Tie control to the user', 'Opt-out & delete button', 'Let customers unsubscribe and ask to delete their data.', Icons.toggle_on_rounded, 15),
  _Practice('Take responsibility', 'Breach response plan', 'If data leaks, inform customers quickly and fix the problem.', Icons.report_rounded, 10),
  _Practice('Take responsibility', 'Safe AI-use rule', 'Never paste customer data into public AI chatbots; check AI for bias.', Icons.smart_toy_rounded, 10),
];

const _green = Color(0xFF2E7D32);

class TrustBuilderScreen extends StatefulWidget {
  const TrustBuilderScreen({super.key});
  @override
  State<TrustBuilderScreen> createState() => _TrustBuilderScreenState();
}

class _TrustBuilderScreenState extends State<TrustBuilderScreen> {
  final Set<int> _on = {};

  @override
  Widget build(BuildContext context) {
    final trust = _on.fold<int>(0, (s, i) => s + _practices[i].points);
    final leakRisk = 100 - trust;
    final customers = 200 + trust * 18;
    final mood = trust >= 80 ? Icons.sentiment_very_satisfied_rounded : trust >= 40 ? Icons.sentiment_neutral_rounded : Icons.sentiment_dissatisfied_rounded;

    return ModuleScaffold(
      index: 4,
      maxWidth: 1000,
      children: [
        Panel(
          color: const Color(0xFFFFF8E6),
          borderColor: const Color(0x55F2A900),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.storefront_rounded, size: 34, color: Color(0xFFB07A00)),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'You are the manager of "Pasrur Fashion Hub" – 2,000 customers on WhatsApp and an online store with AI product suggestions. '
                'Customers are worried about privacy. Switch on good practices and watch trust grow.',
                style: TextStyle(fontSize: 14.5, height: 1.45),
              ),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _stat('Customer trust', '$trust%', mood, _green)),
          const SizedBox(width: 10),
          Expanded(child: _stat('Data leak risk', '$leakRisk%', leakRisk > 60 ? Icons.warning_amber_rounded : Icons.shield_rounded, AppColors.red)),
          const SizedBox(width: 10),
          Expanded(child: _stat('Loyal customers', '$customers', Icons.shopping_bag_rounded, AppColors.blue)),
        ]),
        const SizedBox(height: 12),
        Panel(child: Meter(label: 'Public trust', value: trust)),
        const SizedBox(height: 8),
        const SectionTitle('Good practices (the 5 T\'s)'),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 680 ? 2 : 1;
          final w = (c.maxWidth - 10 * (cols - 1)) / cols;
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (var i = 0; i < _practices.length; i++) SizedBox(width: w, child: _practiceTile(i)),
          ]);
        }),
        const SizedBox(height: 14),
        InfoBox(
          color: trust == 100 ? _green : AppColors.blue,
          icon: trust == 100 ? Icons.emoji_events_rounded : Icons.lightbulb_rounded,
          title: trust == 100 ? 'Fully trusted business!' : 'Privacy by Design',
          text: trust == 100
              ? 'All 5 T\'s in place: Transparency, Take only what is needed, Tight security, Tie control to the user, Take responsibility. Trust brings loyal customers – and European buyers expect GDPR-level care.'
              : 'Build the lock with the door, not after the theft. Turn on all practices to reach 100% trust.',
        ),
      ],
    );
  }

  Widget _practiceTile(int i) {
    final p = _practices[i];
    final on = _on.contains(i);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: on ? const Color(0xFFEAF6EC) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: on ? _green : const Color(0x14000000), width: on ? 1.5 : 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => setState(() => on ? _on.remove(i) : _on.add(i)),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
            child: Row(children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: (on ? _green : Colors.grey).withValues(alpha: .12), borderRadius: BorderRadius.circular(12)),
                child: Icon(p.icon, color: on ? _green : Colors.grey),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.t.toUpperCase(), style: const TextStyle(fontSize: 10.5, letterSpacing: .8, fontWeight: FontWeight.w800, color: Colors.black45)),
                  Text(p.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5)),
                  const SizedBox(height: 2),
                  Text(p.action, style: const TextStyle(fontSize: 12.5, color: Colors.black54, height: 1.3)),
                ]),
              ),
              Switch(value: on, activeTrackColor: _green, onChanged: (v) => setState(() => v ? _on.add(i) : _on.remove(i))),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _stat(String label, String value, IconData icon, Color c) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: c.withValues(alpha: .3)),
          boxShadow: [BoxShadow(color: c.withValues(alpha: .08), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(children: [
          Icon(icon, color: c, size: 26),
          FittedBox(child: Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c))),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.black54)),
        ]),
      );
}
