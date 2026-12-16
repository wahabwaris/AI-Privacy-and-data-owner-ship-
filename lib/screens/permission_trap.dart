import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets.dart';

class _Perm {
  final String name;
  final IconData icon;
  final bool needed;
  final int risk;
  final String whatTheyGet;
  const _Perm(this.name, this.icon, this.needed, this.risk, this.whatTheyGet);
}

const _perms = [
  _Perm('Camera (flashlight)', Icons.flashlight_on_rounded, true, 0, 'Needed – the torch uses the camera flash.'),
  _Perm('Contacts', Icons.contacts_rounded, false, 25, 'Names and numbers of all your family and friends – can be sold or used for spam and loan-app harassment.'),
  _Perm('Location (always)', Icons.location_on_rounded, false, 20, 'Your home, university and every place you visit, 24/7.'),
  _Perm('Microphone', Icons.mic_rounded, false, 20, 'Can record audio around you; voice samples can be used for voice cloning.'),
  _Perm('Photos & Gallery', Icons.photo_library_rounded, false, 20, 'Your private photos, CNIC pictures, screenshots of bank details.'),
  _Perm('SMS', Icons.sms_rounded, false, 15, 'Can read OTP codes sent by your bank, JazzCash or Easypaisa.'),
];

class PermissionTrapScreen extends StatefulWidget {
  const PermissionTrapScreen({super.key});
  @override
  State<PermissionTrapScreen> createState() => _PermissionTrapScreenState();
}

class _PermissionTrapScreenState extends State<PermissionTrapScreen> {
  int _index = 0;
  final Map<int, bool> _answers = {};
  bool _installed = false;

  int get _risk => _answers.entries.where((e) => e.value).fold(0, (s, e) => s + _perms[e.key].risk);

  void _answer(bool allow) => setState(() {
        _answers[_index] = allow;
        _index++;
      });

  void _reset() => setState(() {
        _index = 0;
        _answers.clear();
        _installed = false;
      });

  @override
  Widget build(BuildContext context) {
    final Widget content;
    if (!_installed) {
      content = _storeCard();
    } else if (_index < _perms.length) {
      content = _dialog();
    } else {
      content = _result();
    }
    return ModuleScaffold(
      index: 1,
      children: [
        AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: KeyedSubtree(key: ValueKey('$_installed-$_index'), child: content)),
      ],
    );
  }

  Widget _centered(Widget child) => Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 460), child: child));

  Widget _storeCard() => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const ModuleIntro('Imagine you need a torch. You open the app store and find this free app with 10 million downloads.'),
        _centered(Panel(
          padding: const EdgeInsets.all(22),
          child: Column(children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFFFD54F), Color(0xFFFFA000)]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: const [BoxShadow(color: Color(0x33FFA000), blurRadius: 16, offset: Offset(0, 6))],
              ),
              child: const Icon(Icons.flashlight_on_rounded, size: 52, color: Colors.white),
            ),
            const SizedBox(height: 14),
            const Text('Super Bright Torch FREE', textAlign: TextAlign.center, style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            const Text('Tools · Contains ads', style: TextStyle(color: Colors.black45)),
            const SizedBox(height: 14),
            const Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _StoreStat('4.3 ★', '2M reviews'),
              _StoreStat('10M+', 'Downloads'),
              _StoreStat('Free', 'Price'),
            ]),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: AppColors.green),
                onPressed: () => setState(() => _installed = true),
                icon: const Icon(Icons.download_rounded),
                label: const Text('Install & Open'),
              ),
            ),
          ]),
        )),
        const SizedBox(height: 16),
        const InfoBox(
            color: AppColors.blue,
            icon: Icons.help_outline_rounded,
            title: 'Question for the audience',
            text: 'What does a torch app really need? Keep the answer in mind and see what it asks for.'),
      ]);

  Widget _dialog() {
    final p = _perms[_index];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Text('Permission ${_index + 1} of ${_perms.length}', style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w600)),
        const Spacer(),
        Text('${_answers.values.where((v) => v).length} allowed', style: const TextStyle(color: AppColors.orange, fontWeight: FontWeight.w700)),
      ]),
      const SizedBox(height: 8),
      ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: _index / _perms.length, minHeight: 6, color: AppColors.orange)),
      const SizedBox(height: 26),
      _centered(Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F2FA),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [BoxShadow(color: Color(0x22000000), blurRadius: 24, offset: Offset(0, 10))],
        ),
        child: Column(children: [
          Icon(p.icon, size: 40, color: AppColors.blue),
          const SizedBox(height: 14),
          Text.rich(
            TextSpan(children: [
              const TextSpan(text: 'Allow '),
              const TextSpan(text: 'Super Bright Torch', style: TextStyle(fontWeight: FontWeight.w800)),
              TextSpan(text: ' to access your ${p.name.split(' (').first.toLowerCase()}?'),
            ]),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, height: 1.35),
          ),
          const SizedBox(height: 22),
          SizedBox(width: double.infinity, child: FilledButton(onPressed: () => _answer(true), child: const Text('Allow'))),
          const SizedBox(height: 8),
          SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => _answer(false), child: const Text("Don't allow"))),
        ]),
      )),
      const SizedBox(height: 26),
      Panel(child: Meter(label: 'Your privacy risk so far', value: _risk, higherIsGood: false)),
    ]);
  }

  Widget _result() {
    final risk = _risk;
    final verdict = risk == 0
        ? 'Excellent! You only allowed what a torch really needs.'
        : risk < 40
            ? 'Not bad, but you still gave away data the torch does not need.'
            : 'Danger! This "free" torch now knows a lot about you.';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Panel(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Meter(label: 'Final privacy risk', value: risk, higherIsGood: false),
          const SizedBox(height: 10),
          Text(verdict, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        ]),
      ),
      const SizedBox(height: 10),
      const SectionTitle('What the app got from you'),
      LayoutBuilder(builder: (context, c) {
        final cols = c.maxWidth >= 640 ? 2 : 1;
        final w = (c.maxWidth - 10 * (cols - 1)) / cols;
        return Wrap(spacing: 10, runSpacing: 10, children: [
          for (var i = 0; i < _perms.length; i++) SizedBox(width: w, child: _permResult(i)),
        ]);
      }),
      const SizedBox(height: 14),
      const InfoBox(
          color: AppColors.green,
          icon: Icons.school_rounded,
          title: 'Lesson',
          text:
              'Before tapping Allow, ask: "Does this app really need this?" Check Settings → Apps → Permissions on your phone and remove extra access. Some illegal loan apps in Pakistan used contacts access to harass borrowers\' families.'),
      const SizedBox(height: 14),
      Align(alignment: Alignment.centerLeft, child: OutlinedButton.icon(onPressed: _reset, icon: const Icon(Icons.replay_rounded), label: const Text('Try again'))),
    ]);
  }

  Widget _permResult(int i) {
    final p = _perms[i];
    final allowed = _answers[i]!;
    final color = !allowed ? Colors.grey : (p.needed ? AppColors.green : AppColors.red);
    return Panel(
      padding: const EdgeInsets.all(14),
      borderColor: color.withValues(alpha: .35),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(p.icon, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w800))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: (p.needed ? AppColors.green : AppColors.red).withValues(alpha: .1), borderRadius: BorderRadius.circular(8)),
                child: Text(p.needed ? 'Needed' : 'Not needed',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: p.needed ? AppColors.green : AppColors.red)),
              ),
            ]),
            const SizedBox(height: 4),
            Text(allowed ? p.whatTheyGet : 'Blocked – the app gets nothing.', style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.35)),
          ]),
        ),
      ]),
    );
  }
}

class _StoreStat extends StatelessWidget {
  final String big;
  final String small;
  const _StoreStat(this.big, this.small);
  @override
  Widget build(BuildContext context) => Column(children: [
        Text(big, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
        Text(small, style: const TextStyle(fontSize: 11.5, color: Colors.black45)),
      ]);
}
