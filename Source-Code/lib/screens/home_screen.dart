import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import 'first_aid_screen.dart';
import 'history_reports_settings_screens.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.state,
    required this.onNavigateTab,
  });

  final AppState state;
  final void Function(int index) onNavigateTab;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, state.languageCode);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.appName, style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: s.settingsTitle,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsScreen(state: state)),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: SnakeSafeTheme.venomousRed.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: SnakeSafeTheme.venomousRed.withOpacity(0.5)),
            ),
            child: Row(
              children: [
                const Icon(Icons.emergency_rounded, color: SnakeSafeTheme.venomousRed, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    s.emergencyBanner,
                    style: TextStyle(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: [
              _QuickActionCard(
                icon: Icons.camera_alt_outlined,
                label: s.quickIdentify,
                color: SnakeSafeTheme.primaryGreen,
                onTap: () => onNavigateTab(1),
              ),
              _QuickActionCard(
                icon: Icons.medical_services_outlined,
                label: s.quickFirstAid,
                color: SnakeSafeTheme.venomousRed,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => FirstAidScreen(state: state)),
                  );
                },
              ),
              _QuickActionCard(
                icon: Icons.support_agent_outlined,
                label: s.quickRescuers,
                color: SnakeSafeTheme.cautionAmber,
                onTap: () => onNavigateTab(2),
              ),
              _QuickActionCard(
                icon: Icons.menu_book_outlined,
                label: s.navEncyclopedia,
                color: SnakeSafeTheme.safeTeal,
                onTap: () => onNavigateTab(3),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => HistoryScreen(state: state)),
                    );
                  },
                  icon: const Icon(Icons.history),
                  label: Text('${s.quickHistory} (${state.history.length})'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ReportsScreen(state: state)),
                    );
                  },
                  icon: const Icon(Icons.note_alt_outlined),
                  label: Text('${s.quickReports} (${state.reports.length})'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.offline_pin_outlined, color: SnakeSafeTheme.primaryGreen),
                      const SizedBox(width: 8),
                      Text(
                        'Offline-First Safety Coverage',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '• ${state.speciesCatalog.length} verified Indian snake species profiles\n'
                    '• WHO & MoHFW snakebite first-aid checklist\n'
                    '• Encounter safety guides (House, Garden, Farm, Public)\n'
                    '• Saved history, bookmarks, and private reports stored locally',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: color.withOpacity(0.10),
          border: Border.all(color: color.withOpacity(0.35)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
