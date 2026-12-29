import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/app_localizations.dart';
import '../models/rescuer_contact.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/geo_and_validation.dart';

class RescuersScreen extends StatefulWidget {
  const RescuersScreen({super.key, required this.state});
  final AppState state;

  @override
  State<RescuersScreen> createState() => _RescuersScreenState();
}

class _RescuersScreenState extends State<RescuersScreen> {
  String _query = '';
  bool _savedOnly = false;

  Future<void> _confirmAndDial(RescuerContact r) async {
    if (!r.isContactable) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Open phone dialer?'),
        content: Text(
          'This will open your phone dialer for ${r.name} (${r.phone}). '
          'SnakeSafe does NOT automatically place calls or confirm dispatch.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Open Dialer')),
        ],
      ),
    );
    if (ok == true) {
      final uri = Uri(scheme: 'tel', path: r.phone);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, widget.state.languageCode);
    final list = widget.state.rescuers.where((r) {
      if (_savedOnly && !widget.state.savedRescuerIds.contains(r.id)) return false;
      if (_query.trim().isNotEmpty) {
        final q = _query.toLowerCase();
        return r.name.toLowerCase().contains(q) ||
            r.city.toLowerCase().contains(q) ||
            r.area.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    if (widget.state.userLat != null && widget.state.userLon != null) {
      list.sort((a, b) {
        final da = GeoUtils.distanceKm(widget.state.userLat!, widget.state.userLon!, a.latitude, a.longitude);
        final db = GeoUtils.distanceKm(widget.state.userLat!, widget.state.userLon!, b.latitude, b.longitude);
        return da.compareTo(db);
      });
    }

    return Scaffold(
      appBar: AppBar(title: Text(s.navRescuers)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search city, area, or helpline',
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Saved only'),
                  selected: _savedOnly,
                  onSelected: (v) => setState(() => _savedOnly = v),
                ),
                const SizedBox(width: 10),
                if (!widget.state.locationConsent)
                  const Expanded(
                    child: Text(
                      'Location disabled (enable in Settings for distance sorting)',
                      style: TextStyle(fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No matching rescue contacts found.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final r = list[index];
                      final isSaved = widget.state.savedRescuerIds.contains(r.id);
                      final color = r.verificationStatus == RescuerVerificationStatus.verifiedPublic
                          ? SnakeSafeTheme.primaryGreen
                          : SnakeSafeTheme.cautionAmber;

                      String subtitle = '${r.organization} • ${r.area}\n${r.badgeLabel}';
                      if (widget.state.userLat != null && widget.state.userLon != null) {
                        final km = GeoUtils.distanceKm(
                          widget.state.userLat!,
                          widget.state.userLon!,
                          r.latitude,
                          r.longitude,
                        );
                        subtitle += ' • ~${km.toStringAsFixed(0)} km';
                      }

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    r.isAuthorized ? Icons.verified_outlined : Icons.info_outline,
                                    color: color,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      r.name,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                    ),
                                  ),
                                  IconButton(
                                    icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_outline),
                                    onPressed: () => widget.state.toggleSavedRescuer(r.id),
                                  ),
                                ],
                              ),
                              Text(subtitle, style: const TextStyle(height: 1.4)),
                              const SizedBox(height: 6),
                              Text(r.notes, style: Theme.of(context).textTheme.bodySmall),
                              const SizedBox(height: 10),
                              FilledButton.icon(
                                onPressed: r.isContactable ? () => _confirmAndDial(r) : null,
                                icon: const Icon(Icons.phone_outlined),
                                label: Text(
                                  r.isContactable ? 'Dial ${r.phone}' : 'Disabled (Demo Record)',
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
