import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../data/safety_and_first_aid_data.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class FirstAidScreen extends StatelessWidget {
  const FirstAidScreen({super.key, required this.state});
  final AppState state;

  Future<void> _confirmCall(BuildContext context, String number) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Open dialer for $number?'),
        content: const Text(
          'SnakeSafe opens your phone dialer only. It does NOT automatically place emergency calls or confirm dispatch.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Open Dialer')),
        ],
      ),
    );
    if (ok == true) {
      final uri = Uri(scheme: 'tel', path: number);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, state.languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(s.navFirstAid)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: SnakeSafeTheme.venomousRed.withOpacity(0.10),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Official Emergency Numbers (India)',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      FilledButton.icon(
                        style: FilledButton.styleFrom(backgroundColor: SnakeSafeTheme.venomousRed),
                        onPressed: () => _confirmCall(context, '112'),
                        icon: const Icon(Icons.call),
                        label: const Text('Dial 112 (Emergency)'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _confirmCall(context, '108'),
                        icon: const Icon(Icons.local_hospital_outlined),
                        label: const Text('Dial 108 (Ambulance)'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            s.dosTitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: SnakeSafeTheme.primaryGreen,
                ),
          ),
          const SizedBox(height: 8),
          ...kFirstAidDos.map(
            (step) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.check_circle_outline, color: SnakeSafeTheme.primaryGreen),
                title: Text(step),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            s.dontsTitle,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: SnakeSafeTheme.venomousRed,
                ),
          ),
          const SizedBox(height: 8),
          ...kFirstAidDonts.map(
            (step) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.cancel_outlined, color: SnakeSafeTheme.venomousRed),
                title: Text(step),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Encounter Safety by Environment',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...kEncounterSafetySections.map(
            (section) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ExpansionTile(
                title: Text(section.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                children: section.steps
                    .map((st) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('• '),
                              Expanded(child: Text(st)),
                            ],
                          ),
                        ))
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(kFirstAidSourceNote, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
