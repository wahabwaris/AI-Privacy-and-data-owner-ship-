import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets.dart';

class _Stage {
  final String name;
  final IconData icon;
  final String meaning;
  final String story;
  final String risk;
  const _Stage(this.name, this.icon, this.meaning, this.story, this.risk);
}

const _stages = [
  _Stage('Collect', Icons.touch_app_rounded, 'The app records what you type, watch, like, say, where you are and your face.',
      'Ali opens TikTok at 11 pm in Pasrur and watches 3 cricket videos to the end, skips a cooking video, and likes a bike video.',
      'Apps often collect more than they need (contacts, location all the time).'),
  _Stage('Store', Icons.cloud_upload_rounded, 'The data is saved on company servers, often in another country.',
      'Ali\'s watch history, phone model, location and time are saved on servers outside Pakistan.',
      'Pakistani law is hard to apply to data stored abroad. Hackers target big servers.'),
  _Stage('Analyse', Icons.psychology_rounded, 'AI finds patterns and builds a profile – even guessing things you never told.',
      'AI guesses: male, 18–24, student, loves cricket, wants a motorbike, awake late at night.',
      'Guesses can be wrong or very private (health, mood, money problems).'),
  _Stage('Use', Icons.campaign_rounded, 'The profile is used for ads, recommendations, decisions and to train AI.',
      'Ali\'s feed fills with cricket clips and bike ads. He scrolls 2 hours longer than planned.',
      'Manipulation, addiction, unfair decisions (loans, jobs).'),
  _Stage('Share', Icons.share_rounded, 'Data goes to advertisers, partners, data brokers – or leaks to criminals.',
      'A bike dealer\'s ad network gets Ali\'s interest. A leaked list gives scammers his number.',
      'Fraud calls, fake SIMs, spam, identity theft.'),
  _Stage('Keep / Delete', Icons.inventory_2_rounded, 'Data is kept for months or years. Deleting a post may not delete every copy.',
      'Ali deletes his account, but old backups and shared copies may still exist.',
      'No "right to be forgotten" in Pakistan yet. Data lives longer than you think.'),
];

const _blue = Color(0xFF1565C0);

class DataJourneyScreen extends StatefulWidget {
  const DataJourneyScreen({super.key});
  @override
  State<DataJourneyScreen> createState() => _DataJourneyScreenState();
}

class _DataJourneyScreenState extends State<DataJourneyScreen> {
  int _step = 0;

  Widget _stageChip(int i, {double? width}) {
    final active = i == _step;
    final done = i < _step;
    return GestureDetector(
      onTap: () => setState(() => _step = i),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(
          color: active ? _blue : (done ? _blue.withValues(alpha: .12) : Colors.white),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: active || done ? _blue : const Color(0x22000000), width: 1.5),
          boxShadow: active ? [BoxShadow(color: _blue.withValues(alpha: .3), blurRadius: 12, offset: const Offset(0, 4))] : null,
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(done ? Icons.check_circle_rounded : _stages[i].icon, color: active ? Colors.white : _blue, size: 24),
          const SizedBox(height: 4),
          Text('${i + 1}. ${_stages[i].name}',
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: active ? Colors.white : _blue)),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = _stages[_step];
    final last = _step == _stages.length - 1;

    return ModuleScaffold(
      index: 0,
      maxWidth: 960,
      children: [
        const ModuleIntro('One tap on your phone starts a long journey. Follow Ali\'s data step by step – tap any stage or press Next.'),
        LayoutBuilder(builder: (context, c) {
          if (c.maxWidth >= 680) {
            return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              for (var i = 0; i < _stages.length; i++) ...[
                Expanded(child: _stageChip(i)),
                if (i < _stages.length - 1) const Icon(Icons.chevron_right_rounded, color: AppColors.gold),
              ],
            ]);
          }
          return SizedBox(
            height: 86,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _stages.length,
              separatorBuilder: (_, _) => const Icon(Icons.chevron_right_rounded, color: AppColors.gold),
              itemBuilder: (_, i) => _stageChip(i, width: 86),
            ),
          );
        }),
        const SizedBox(height: 18),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, a) => FadeTransition(
            opacity: a,
            child: SlideTransition(position: Tween(begin: const Offset(.04, 0), end: Offset.zero).animate(a), child: child),
          ),
          child: Panel(
            key: ValueKey(_step),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: _blue, borderRadius: BorderRadius.circular(16)),
                  child: Icon(s.icon, color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('STAGE ${_step + 1} OF ${_stages.length}',
                        style: const TextStyle(fontSize: 11, letterSpacing: 1.2, fontWeight: FontWeight.w800, color: Colors.black45)),
                    Text(s.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: _blue)),
                  ]),
                ),
              ]),
              const SizedBox(height: 14),
              InfoBox(color: _blue, icon: Icons.lightbulb_rounded, title: 'What happens', text: s.meaning),
              const SizedBox(height: 10),
              InfoBox(color: const Color(0xFF6A1B9A), icon: Icons.person_rounded, title: 'Ali\'s story', text: s.story),
              const SizedBox(height: 10),
              InfoBox(color: AppColors.red, icon: Icons.warning_amber_rounded, title: 'Privacy risk', text: s.risk),
            ]),
          ),
        ),
        const SizedBox(height: 18),
        Row(children: [
          if (_step > 0)
            OutlinedButton.icon(onPressed: () => setState(() => _step--), icon: const Icon(Icons.arrow_back_rounded), label: const Text('Back')),
          const Spacer(),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: _blue),
            onPressed: () {
              if (!last) {
                setState(() => _step++);
              } else {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    icon: const Icon(Icons.flag_rounded, color: _blue, size: 36),
                    title: const Text('Lesson'),
                    content: const Text(
                        'One tap from you travels through 6 stages. At every stage the company decides what happens – unless laws and good practice give control back to you.'),
                    actions: [FilledButton(onPressed: () => Navigator.pop(context), child: const Text('Got it'))],
                  ),
                );
              }
            },
            icon: Icon(last ? Icons.flag_rounded : Icons.arrow_forward_rounded),
            label: Text(last ? 'Show lesson' : 'Next stage'),
          ),
        ]),
      ],
    );
  }
}
