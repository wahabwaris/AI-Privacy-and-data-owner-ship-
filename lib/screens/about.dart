import 'package:flutter/material.dart';
import '../modules.dart';
import '../theme.dart';
import '../widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(title: const Text('About this demo', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: responsivePadding(width, 760),
        children: [
          Panel(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.school_rounded, color: AppColors.blue),
                SizedBox(width: 8),
                Text('Superior University, Pasrur Campus', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              ]),
              const SizedBox(height: 12),
              _row('Group', 'Group F'),
              _row('Session', '2024 – 2026'),
              _row('Supervisor', 'Professor Wahab Waris (SE)'),
              const SizedBox(height: 8),
              const Text('Research question', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.blue)),
              const SizedBox(height: 4),
              const Text(
                'What happens to personal data when people use AI-powered platforms, and how can organisations protect privacy and build public trust?',
                style: TextStyle(fontSize: 14.5, height: 1.45, fontStyle: FontStyle.italic),
              ),
            ]),
          ),
          const SizedBox(height: 8),
          const SectionTitle('Modules'),
          for (var i = 0; i < modules.length; i++)
            Card(
              child: ListTile(
                leading: CircleAvatar(backgroundColor: modules[i].color, child: Icon(modules[i].icon, color: Colors.white, size: 20)),
                title: Text('${i + 1}. ${modules[i].title}', style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text(modules[i].subtitle),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => modules[i].builder())),
              ),
            ),
          const SizedBox(height: 12),
          const InfoBox(
            color: AppColors.green,
            icon: Icons.privacy_tip_rounded,
            title: 'Privacy of this app',
            text: 'This app requests no permissions, uses no internet and saves nothing. All names, numbers and messages are fictional examples for education.',
          ),
        ],
      ),
    );
  }

  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(children: [
          SizedBox(width: 100, child: Text(k, style: const TextStyle(color: Colors.black54))),
          Expanded(child: Text(v, style: const TextStyle(fontWeight: FontWeight.w700))),
        ]),
      );
}
