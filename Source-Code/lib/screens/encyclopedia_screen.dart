import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../models/snake_species.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';

class EncyclopediaScreen extends StatefulWidget {
  const EncyclopediaScreen({super.key, required this.state});
  final AppState state;

  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  String _query = '';
  VenomClassification? _filter;
  bool _bookmarksOnly = false;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, widget.state.languageCode);
    final items = widget.state.speciesCatalog.where((sp) {
      if (_bookmarksOnly && !widget.state.bookmarkedSpeciesIds.contains(sp.id)) {
        return false;
      }
      if (_filter != null && sp.venomClassification != _filter) {
        return false;
      }
      if (_query.trim().isNotEmpty) {
        final q = _query.toLowerCase();
        return sp.commonName.toLowerCase().contains(q) ||
            sp.scientificName.toLowerCase().contains(q) ||
            sp.tamilName.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text(s.navEncyclopedia)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search common, Tamil, or scientific name',
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _filter == null && !_bookmarksOnly,
                  onSelected: (_) => setState(() {
                    _filter = null;
                    _bookmarksOnly = false;
                  }),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Venomous'),
                  selected: _filter == VenomClassification.venomousHigh,
                  onSelected: (v) => setState(
                    () => _filter = v ? VenomClassification.venomousHigh : null,
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Mildly Venomous'),
                  selected: _filter == VenomClassification.mildlyVenomous,
                  onSelected: (v) => setState(
                    () => _filter = v ? VenomClassification.mildlyVenomous : null,
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Non-Venomous'),
                  selected: _filter == VenomClassification.nonVenomous,
                  onSelected: (v) => setState(
                    () => _filter = v ? VenomClassification.nonVenomous : null,
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Bookmarked'),
                  selected: _bookmarksOnly,
                  onSelected: (v) => setState(() => _bookmarksOnly = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('No matching snake species found.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final sp = items[index];
                      final isSaved = widget.state.bookmarkedSpeciesIds.contains(sp.id);
                      final badgeColor = sp.venomClassification == VenomClassification.venomousHigh
                          ? SnakeSafeTheme.venomousRed
                          : sp.venomClassification == VenomClassification.mildlyVenomous
                              ? SnakeSafeTheme.cautionAmber
                              : SnakeSafeTheme.safeTeal;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          title: Text(sp.commonName, style: const TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text('${sp.scientificName} • ${sp.tamilName}\n${sp.venomClassification.shortLabel}'),
                          isThreeLine: true,
                          leading: CircleAvatar(
                            backgroundColor: badgeColor.withOpacity(0.15),
                            child: Icon(Icons.pest_control_outlined, color: badgeColor),
                          ),
                          trailing: IconButton(
                            icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_outline),
                            onPressed: () => widget.state.toggleBookmark(sp.id),
                          ),
                          onTap: () => _showDetails(context, sp),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _showDetails(BuildContext context, SnakeSpecies sp) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.72,
        builder: (context, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.all(20),
          children: [
            Text(sp.commonName, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            Text('${sp.scientificName} • ${sp.tamilName}', style: const TextStyle(fontStyle: FontStyle.italic)),
            const SizedBox(height: 10),
            Text(sp.venomClassification.label, style: const TextStyle(fontWeight: FontWeight.bold)),
            const Divider(height: 24),
            Text('Habitat', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            Text(sp.habitat),
            const SizedBox(height: 12),
            Text('Distribution', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            Text(sp.distribution),
            const SizedBox(height: 12),
            Text('Identifying Traits', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            ...sp.identifyingTraits.map((t) => Text('• $t')),
            const SizedBox(height: 12),
            Text('Safety Instructions', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            ...sp.safetyInstructions.map((t) => Text('• $t')),
            const SizedBox(height: 12),
            Text('Educational Notes', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            Text(sp.educationalInfo),
            const SizedBox(height: 12),
            Text('Source: ${sp.sourceReference}', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
