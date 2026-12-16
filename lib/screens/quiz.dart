import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets.dart';

class _Q {
  final String q;
  final List<String> options;
  final int answer;
  final String why;
  const _Q(this.q, this.options, this.answer, this.why);
}

const _questions = [
  _Q('Which of these is SENSITIVE personal data?', ['Your favourite colour', 'Your fingerprint / face scan', 'The weather in Pasrur'], 1,
      'Biometric data cannot be changed like a password, so a leak is permanent.'),
  _Q('An app is free. How does it usually earn money?', ['From the government', 'From your data and advertising', 'It earns nothing'], 1,
      '"If the app is free, you are often paying with your data."'),
  _Q('Your bank calls and asks for the OTP. What do you do?', ['Share it – it\'s the bank', 'Never share it and call the official helpline', 'Share half of it'], 1,
      'Banks never ask for OTP or PIN. Anyone asking is a scammer.'),
  _Q('What is "inferred data"?', ['Data you typed yourself', 'Things the AI guesses about you from clues', 'Data stored on a USB'], 1,
      'AI can guess your age, income, mood or health from small clues.'),
  _Q('Which Pakistani law makes identity theft and unauthorised data use a crime?', ['PECA 2016', 'Traffic Act', 'Income Tax Ordinance'], 0,
      'The Prevention of Electronic Crimes Act 2016. A full Personal Data Protection law is still a draft.'),
  _Q('What should you NOT paste into a public AI chatbot?', ['A grammar question', 'Your CNIC, bank details or private photos', 'A maths problem'], 1,
      'What you type may be stored and used to train AI.'),
  _Q('What does "end-to-end encryption" (WhatsApp) mean?', ['Messages are public', 'Only sender and receiver can read messages', 'Messages are deleted after reading'], 1,
      'Encryption turns messages into secret code that only the right people can read.'),
  _Q('Which builds the MOST trust in an organisation?', ['Long terms nobody reads', 'Collecting as much data as possible', 'Being transparent and giving users control'], 2,
      'Trust = Know + Control + Accountability.'),
];

const _teal = Color(0xFF00838F);

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _i = 0;
  int _score = 0;
  int? _picked;

  @override
  Widget build(BuildContext context) {
    return ModuleScaffold(
      index: 5,
      maxWidth: 760,
      children: _i >= _questions.length ? _result() : _question(_questions[_i]),
    );
  }

  List<Widget> _question(_Q q) => [
        Row(children: [
          Text('Question ${_i + 1} / ${_questions.length}', style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w600)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: _teal.withValues(alpha: .1), borderRadius: BorderRadius.circular(20)),
            child: Text('Score $_score', style: const TextStyle(fontWeight: FontWeight.w800, color: _teal)),
          ),
        ]),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: (_i + (_picked == null ? 0 : 1)) / _questions.length),
            duration: const Duration(milliseconds: 400),
            builder: (_, v, _) => LinearProgressIndicator(value: v, minHeight: 8, color: _teal, backgroundColor: const Color(0x14000000)),
          ),
        ),
        const SizedBox(height: 18),
        Panel(
          padding: const EdgeInsets.all(20),
          child: Text(q.q, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, height: 1.3)),
        ),
        const SizedBox(height: 14),
        for (var o = 0; o < q.options.length; o++) _option(q, o),
        if (_picked != null) ...[
          const SizedBox(height: 8),
          InfoBox(
            color: _picked == q.answer ? AppColors.green : AppColors.red,
            icon: _picked == q.answer ? Icons.check_circle_rounded : Icons.lightbulb_rounded,
            title: _picked == q.answer ? 'Correct!' : 'Not quite',
            text: q.why,
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: _teal),
              onPressed: () => setState(() {
                _i++;
                _picked = null;
              }),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(_i < _questions.length - 1 ? 'Next question' : 'See score'),
            ),
          ),
        ],
      ];

  Widget _option(_Q q, int o) {
    Color bg = Colors.white;
    Color border = const Color(0x14000000);
    Widget? trailing;
    if (_picked != null) {
      if (o == q.answer) {
        bg = const Color(0xFFEAF6EC);
        border = AppColors.green;
        trailing = const Icon(Icons.check_circle_rounded, color: AppColors.green);
      } else if (o == _picked) {
        bg = const Color(0xFFFDECEC);
        border = AppColors.red;
        trailing = const Icon(Icons.cancel_rounded, color: AppColors.red);
      }
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: bg,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14), side: BorderSide(color: border, width: 1.4)),
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          onTap: _picked != null
              ? null
              : () => setState(() {
                    _picked = o;
                    if (o == q.answer) _score++;
                  }),
          leading: CircleAvatar(radius: 15, backgroundColor: _teal.withValues(alpha: .12), child: Text(String.fromCharCode(65 + o), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: _teal))),
          title: Text(q.options[o], style: const TextStyle(fontWeight: FontWeight.w600)),
          trailing: trailing,
        ),
      ),
    );
  }

  List<Widget> _result() {
    final pct = (_score / _questions.length * 100).round();
    final label = pct >= 80 ? 'Privacy Champion!' : pct >= 50 ? 'Good – keep learning' : 'Your data is at risk!';
    return [
      const SizedBox(height: 10),
      Icon(pct >= 80 ? Icons.emoji_events_rounded : Icons.shield_rounded, size: 92, color: pct >= 80 ? AppColors.gold : _teal),
      const SizedBox(height: 8),
      Text('$_score / ${_questions.length}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 44, fontWeight: FontWeight.w900, color: _teal)),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
      const SizedBox(height: 22),
      Panel(child: Meter(label: 'Privacy awareness', value: pct)),
      const SizedBox(height: 20),
      Center(
        child: OutlinedButton.icon(
          onPressed: () => setState(() {
            _i = 0;
            _score = 0;
            _picked = null;
          }),
          icon: const Icon(Icons.replay_rounded),
          label: const Text('Restart quiz'),
        ),
      ),
    ];
  }
}
