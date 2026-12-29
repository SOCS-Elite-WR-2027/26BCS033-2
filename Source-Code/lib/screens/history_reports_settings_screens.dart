import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/encounter_report.dart';
import '../providers/app_state.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, state.languageCode);
    return Scaffold(
      appBar: AppBar(title: Text(s.quickHistory)),
      body: state.history.isEmpty
          ? const Center(child: Text('No identification records saved yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.history.length,
              itemBuilder: (context, index) {
                final rec = state.history[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(rec.speciesName, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(
                      '${rec.isDemonstration ? "DEMO RESULT • " : ""}${rec.venomClassification.shortLabel}\n'
                      '${rec.createdAt.toLocal()}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => state.deleteHistoryRecord(rec.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key, required this.state});
  final AppState state;

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  Future<void> _showCreateDialog() async {
    final locCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final speciesCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Private Encounter Report'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Stored locally on this device only. NOT submitted to wildlife authorities.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 10),
              TextField(controller: locCtrl, decoration: const InputDecoration(labelText: 'Approximate location')),
              const SizedBox(height: 8),
              TextField(controller: speciesCtrl, decoration: const InputDecoration(labelText: 'Possible species')),
              const SizedBox(height: 8),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description / observation'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              final now = DateTime.now();
              await widget.state.addReport(
                EncounterReport(
                  id: now.microsecondsSinceEpoch.toString(),
                  dateIso: now.toIso8601String().split('T').first,
                  timeLabel: '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}',
                  approximateLocation: locCtrl.text.trim().isEmpty ? 'Unspecified' : locCtrl.text.trim(),
                  possibleSpecies: speciesCtrl.text.trim().isEmpty ? 'Unknown' : speciesCtrl.text.trim(),
                  description: descCtrl.text.trim(),
                  resolution: 'Kept safe distance',
                ),
              );
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Save Locally'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, widget.state.languageCode);
    return Scaffold(
      appBar: AppBar(title: Text(s.quickReports)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Report'),
      ),
      body: widget.state.reports.isEmpty
          ? const Center(child: Text('No private encounter reports saved yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.state.reports.length,
              itemBuilder: (context, index) {
                final rep = widget.state.reports[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text('${rep.possibleSpecies} — ${rep.approximateLocation}'),
                    subtitle: Text('${rep.dateIso} ${rep.timeLabel}\n${rep.description}'),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => widget.state.deleteReport(rep.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, state.languageCode);
    return Scaffold(
      appBar: AppBar(title: Text(s.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Language / மொழி'),
            subtitle: Text(state.languageCode == 'ta' ? 'தமிழ் (Tamil)' : 'English'),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'en', label: Text('EN')),
                ButtonSegment(value: 'ta', label: Text('தமிழ்')),
              ],
              selected: {state.languageCode},
              onSelectionChanged: (sel) => state.setLanguage(sel.first),
            ),
          ),
          const Divider(),
          ListTile(
            title: const Text('Theme'),
            trailing: DropdownButton<ThemeMode>(
              value: state.themeMode,
              onChanged: (m) {
                if (m != null) state.setThemeMode(m);
              },
              items: const [
                DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
                DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
              ],
            ),
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Allow approximate location for distance sorting'),
            subtitle: const Text(
              'Coordinates are used locally only and never transmitted without explicit user action.',
            ),
            value: state.locationConsent,
            onChanged: (v) => state.setLocationConsent(v),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.delete_forever_outlined, color: Colors.red),
            title: const Text('Clear all saved local data'),
            subtitle: const Text('Deletes ID history, reports, bookmarks, and saved rescuers.'),
            onTap: () async {
              await state.clearAllUserData();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Local data cleared.')),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
