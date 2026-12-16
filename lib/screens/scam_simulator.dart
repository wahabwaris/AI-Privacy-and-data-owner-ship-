import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets.dart';

class _Option {
  final String text;
  final bool safe;
  final String feedback;
  const _Option(this.text, this.safe, this.feedback);
}

class _Scenario {
  final String title;
  final IconData icon;
  final String from;
  final String channel;
  final String message;
  final List<_Option> options;
  final List<String> redFlags;
  const _Scenario(this.title, this.icon, this.from, this.channel, this.message, this.options, this.redFlags);
}

const _scenarios = [
  _Scenario('Fake wallet SMS', Icons.sms_rounded, '+92 3XX XXXXXXX', 'SMS',
      'Dear customer, your mobile wallet account will be BLOCKED in 2 hours due to incomplete biometric. Reply with the 6-digit code we just sent to keep your account active.',
      [
        _Option('Send the code quickly so my account is not blocked', false, 'That code is an OTP. With it, the scammer can log in and empty your wallet.'),
        _Option('Ignore, block the number, and call the official helpline myself', true, 'Banks and wallets never ask for OTP or PIN. Always call the official number yourself.'),
      ],
      ['Urgency: "blocked in 2 hours"', 'Message from a normal mobile number', 'Asks for OTP / code']),
  _Scenario('"Parcel stuck" call', Icons.local_shipping_rounded, '"Courier Service"', 'Phone call',
      'Assalam-o-Alaikum sir, you ordered shoes online. Your parcel is stuck at the warehouse. Please tell me the code you will receive now to confirm the address.',
      [
        _Option('He knows my order, so he must be real – share the code', false, 'Scammers buy leaked order data. Knowing your name and order does not prove anything.'),
        _Option('Refuse, hang up, and check the order status in the official app', true, 'Couriers never need an OTP to deliver a parcel.'),
      ],
      ['Knows your personal details (leaked data)', 'Asks for a code', 'Pressure to act now']),
  _Scenario('Deepfake voice of a relative', Icons.record_voice_over_rounded, 'Unknown number – sounds like your cousin', 'Voice call',
      '"Bhai, I\'ve had an accident, my phone is broken. Please send Rs. 50,000 to this JazzCash number right now, don\'t tell anyone!"',
      [
        _Option('The voice is exactly his – send the money', false, 'AI can copy a voice from a few seconds of audio taken from videos or voice notes.'),
        _Option('Hang up and call my cousin or his family on their known numbers', true, 'Always verify through another channel. Agree a family "code word" for emergencies.'),
      ],
      ['New number', 'Emergency + secrecy ("don\'t tell anyone")', 'Money to an unknown account']),
  _Scenario('Fake job offer', Icons.work_rounded, 'HR – International Company', 'WhatsApp',
      'Congratulations! You are selected for a work-from-home job, Rs. 80,000/month. Send a photo of your CNIC (front & back), a selfie, and Rs. 2,000 registration fee.',
      [
        _Option('Send CNIC and selfie – it\'s a great salary', false, 'CNIC + selfie can be used to issue SIMs, open accounts or take loans in your name.'),
        _Option('Do not share; search the company\'s official website and report the number', true, 'Real companies do not charge fees or ask for CNIC photos on WhatsApp.'),
      ],
      ['Too good to be true', 'Asks for CNIC photos + selfie', 'Asks for a fee']),
];

class ScamSimulatorScreen extends StatefulWidget {
  const ScamSimulatorScreen({super.key});
  @override
  State<ScamSimulatorScreen> createState() => _ScamSimulatorScreenState();
}

class _ScamSimulatorScreenState extends State<ScamSimulatorScreen> {
  int _i = 0;
  int? _chosen;
  int _score = 0;

  void _choose(int o) {
    if (_chosen != null) return;
    setState(() {
      _chosen = o;
      if (_scenarios[_i].options[o].safe) _score++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      index: 3,
      maxWidth: 760,
      children: _i >= _scenarios.length ? _summary() : _scenario(_scenarios[_i]),
    );
  }

  List<Widget> _scenario(_Scenario s) {
    return [
      Row(children: [
        for (var k = 0; k < _scenarios.length; k++)
          Expanded(
            child: Container(
              height: 6,
              margin: const EdgeInsets.only(right: 6),
              decoration: BoxDecoration(color: k <= _i ? AppColors.red : const Color(0x14000000), borderRadius: BorderRadius.circular(6)),
            ),
          ),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        Text('Scenario ${_i + 1} of ${_scenarios.length}', style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w600)),
        const Spacer(),
        const Icon(Icons.shield_rounded, size: 18, color: AppColors.green),
        const SizedBox(width: 4),
        Text('$_score safe', style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.green)),
      ]),
      const SizedBox(height: 14),
      Text(s.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      const SizedBox(height: 12),
      // Phone-style message
      Panel(
        padding: EdgeInsets.zero,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: const BoxDecoration(
              color: Color(0xFF075E54),
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Row(children: [
              CircleAvatar(radius: 18, backgroundColor: Colors.white24, child: Icon(s.icon, color: Colors.white, size: 20)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(s.from, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                  Text(s.channel, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ]),
              ),
            ]),
          ),
          Container(
            color: const Color(0xFFECE5DD),
            padding: const EdgeInsets.all(14),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topRight: Radius.circular(14), bottomLeft: Radius.circular(14), bottomRight: Radius.circular(14)),
                ),
                child: Text(s.message, style: const TextStyle(fontSize: 15.5, height: 1.45)),
              ),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 18),
      const Text('What will you do?', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
      const SizedBox(height: 8),
      for (var o = 0; o < s.options.length; o++) _optionTile(s, o),
      if (_chosen != null) ...[
        const SizedBox(height: 10),
        InfoBox(
          color: s.options[_chosen!].safe ? AppColors.green : AppColors.red,
          icon: s.options[_chosen!].safe ? Icons.check_circle_rounded : Icons.cancel_rounded,
          title: s.options[_chosen!].safe ? 'Safe choice!' : 'You got scammed',
          text: s.options[_chosen!].feedback,
        ),
        const SizedBox(height: 12),
        Panel(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [Icon(Icons.flag_rounded, color: AppColors.red, size: 20), SizedBox(width: 6), Text('Red flags', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: AppColors.red))]),
            const SizedBox(height: 8),
            for (final f in s.redFlags)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Padding(padding: EdgeInsets.only(top: 6), child: CircleAvatar(radius: 3, backgroundColor: AppColors.red)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(f, style: const TextStyle(height: 1.35))),
                ]),
              ),
          ]),
        ),
        const SizedBox(height: 14),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: AppColors.red),
            onPressed: () => setState(() {
              _i++;
              _chosen = null;
            }),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: Text(_i < _scenarios.length - 1 ? 'Next scenario' : 'See result'),
          ),
        ),
      ],
    ];
  }

  Widget _optionTile(_Scenario s, int o) {
    final opt = s.options[o];
    Color border = const Color(0x14000000);
    Color bg = Colors.white;
    IconData? trailing;
    if (_chosen != null) {
      if (opt.safe) {
        bg = const Color(0xFFEAF6EC);
        border = AppColors.green;
        trailing = Icons.check_circle_rounded;
      } else if (_chosen == o) {
        bg = const Color(0xFFFDECEC);
        border = AppColors.red;
        trailing = Icons.cancel_rounded;
      }
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: border, width: 1.4)),
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          onTap: () => _choose(o),
          leading: CircleAvatar(radius: 15, backgroundColor: AppColors.blue.withValues(alpha: .1), child: Text(String.fromCharCode(65 + o), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800))),
          title: Text(opt.text, style: const TextStyle(fontWeight: FontWeight.w600)),
          trailing: trailing == null ? null : Icon(trailing, color: opt.safe ? AppColors.green : AppColors.red),
        ),
      ),
    );
  }

  List<Widget> _summary() {
    final all = _score == _scenarios.length;
    return [
      const SizedBox(height: 10),
      Icon(all ? Icons.emoji_events_rounded : Icons.shield_outlined, size: 84, color: all ? AppColors.gold : AppColors.blue),
      const SizedBox(height: 10),
      Text('You stayed safe in $_score of ${_scenarios.length} scams', textAlign: TextAlign.center, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
      const SizedBox(height: 20),
      const InfoBox(
          color: AppColors.blue,
          icon: Icons.rule_rounded,
          title: 'Golden rules',
          text:
              '1. Never share OTP, PIN or passwords.\n2. Verify on a known number or the official app.\n3. Urgency + secrecy + money = scam.\n4. Never send CNIC photos to strangers.\n5. Turn on two-step verification on WhatsApp.'),
      const SizedBox(height: 10),
      const InfoBox(
          color: AppColors.orange,
          icon: Icons.link_rounded,
          title: 'Link to our topic',
          text: 'Scammers succeed because our data (name, number, orders, voice) has already leaked from somewhere. Protecting data at organisations reduces these scams.'),
      const SizedBox(height: 16),
      Align(
        alignment: Alignment.centerLeft,
        child: OutlinedButton.icon(
          onPressed: () => setState(() {
            _i = 0;
            _score = 0;
            _chosen = null;
          }),
          icon: const Icon(Icons.replay_rounded),
          label: const Text('Play again'),
        ),
      ),
    ];
  }
}
