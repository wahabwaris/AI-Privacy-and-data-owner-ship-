import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets.dart';

class _Action {
  final String text;
  final IconData icon;
  final List<String> guesses;
  final List<String> ads;
  const _Action(this.text, this.icon, this.guesses, this.ads);
}

const _actions = [
  _Action('Phone is at Superior University, Pasrur every weekday 9am–2pm', Icons.location_on_rounded, ['Student', 'Lives near Pasrur'], ['Laptop offers', 'Student bank account']),
  _Action('Watched 20 cricket highlight videos this week', Icons.sports_cricket_rounded, ['Cricket fan'], ['PSL tickets', 'Cricket bats from Sialkot']),
  _Action('Searched "laptop under 60,000"', Icons.search_rounded, ['Low–medium budget', 'Needs laptop for studies'], ['Easy installment laptops']),
  _Action('Liked 5 bridal dress pages', Icons.favorite_rounded, ['Wedding in family soon'], ['Bridal wear', 'Wedding halls', 'Jewellery']),
  _Action('Uses the phone mostly between 12am and 3am', Icons.nightlight_round, ['Sleeps late', 'May be stressed'], ['Sleep supplements', 'Energy drinks']),
  _Action('Searched "how to get loan fast"', Icons.request_quote_rounded, ['Money problems'], ['Instant loan apps (risky!)']),
  _Action('Typed a CV with CNIC & address into an AI chatbot', Icons.smart_toy_rounded, ['Job seeker', 'Home address + CNIC stored on servers'], ['Job portals', 'Paid CV services']),
  _Action('Opened a medical lab report PDF from WhatsApp', Icons.medical_information_rounded, ['Possible health issue'], ['Clinics', 'Health insurance']),
];

const _purple = Color(0xFF6A1B9A);

class AiProfileScreen extends StatefulWidget {
  const AiProfileScreen({super.key});
  @override
  State<AiProfileScreen> createState() => _AiProfileScreenState();
}

class _AiProfileScreenState extends State<AiProfileScreen> {
  final Set<int> _selected = {};

  Widget _activities() => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SectionTitle('Your activity today'),
        for (var i = 0; i < _actions.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: _selected.contains(i) ? const Color(0xFFF4EAFB) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _selected.contains(i) ? _purple : const Color(0x14000000), width: _selected.contains(i) ? 1.5 : 1),
              ),
              child: CheckboxListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                activeColor: _purple,
                value: _selected.contains(i),
                onChanged: (v) => setState(() => v! ? _selected.add(i) : _selected.remove(i)),
                secondary: Icon(_actions[i].icon, color: _purple),
                title: Text(_actions[i].text, style: const TextStyle(fontSize: 14, height: 1.3)),
              ),
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(onPressed: () => setState(_selected.clear), icon: const Icon(Icons.delete_sweep_rounded), label: const Text('Clear my activity')),
        ),
      ]);

  Widget _profile() {
    final guesses = <String>{for (final i in _selected) ..._actions[i].guesses};
    final ads = <String>{for (final i in _selected) ..._actions[i].ads};
    final knows = (_selected.length / _actions.length * 100).round();

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SectionTitle('What the AI concludes'),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF3A0F70), _purple], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: _purple.withValues(alpha: .3), blurRadius: 18, offset: const Offset(0, 8))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const CircleAvatar(radius: 22, backgroundColor: Colors.white24, child: Icon(Icons.person_rounded, color: Colors.white)),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('AI-generated profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)),
                Text('Built from clues – you never told it this', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ]),
            ),
            Text('$knows%', style: const TextStyle(color: AppColors.gold, fontWeight: FontWeight.w900, fontSize: 22)),
          ]),
          const SizedBox(height: 14),
          if (guesses.isEmpty)
            const Text('Nothing yet… tick some activities.', style: TextStyle(color: Colors.white70))
          else
            Wrap(spacing: 6, runSpacing: 6, children: [
              for (final g in guesses)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Text(g, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: _purple)),
                ),
            ]),
        ]),
      ),
      const SizedBox(height: 14),
      Panel(child: Meter(label: 'How well the AI "knows" you', value: knows, higherIsGood: false)),
      const SizedBox(height: 6),
      const SectionTitle('Ads you will now see'),
      if (ads.isEmpty)
        const Text('No targeted ads yet.', style: TextStyle(color: Colors.black54))
      else
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final a in ads)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: a.contains('risky') ? const Color(0xFFFDECEC) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: a.contains('risky') ? AppColors.red : const Color(0x22000000)),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.campaign_rounded, size: 18, color: a.contains('risky') ? AppColors.red : AppColors.orange),
                const SizedBox(width: 6),
                Text(a, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(width: 6),
                const Text('Ad', style: TextStyle(fontSize: 10, color: Colors.black38, fontWeight: FontWeight.w800)),
              ]),
            ),
        ]),
      const SizedBox(height: 16),
      const InfoBox(
        color: _purple,
        icon: Icons.school_rounded,
        title: 'Lesson: "inferred data"',
        text:
            'AI does not need to listen to you. Small clues (location, likes, searches, time) are combined to guess your age, money, health and family plans. These guesses can be wrong, very private, and used to target you – for example, showing loan apps to someone in money trouble.',
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      index: 2,
      maxWidth: 1100,
      children: [
        const ModuleIntro('Tick the things you did today. Watch the AI build your profile and choose your ads – live.'),
        LayoutBuilder(builder: (context, c) {
          if (c.maxWidth >= 780) {
            return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: _activities()),
              const SizedBox(width: 20),
              Expanded(child: _profile()),
            ]);
          }
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [_activities(), const SizedBox(height: 8), _profile()]);
        }),
      ],
    );
  }
}
