import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../l10n/app_localizations.dart';
import '../models/identification_record.dart';
import '../models/snake_species.dart';
import '../providers/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/geo_and_validation.dart';

class IdentifyScreen extends StatefulWidget {
  const IdentifyScreen({super.key, required this.state});
  final AppState state;

  @override
  State<IdentifyScreen> createState() => _IdentifyScreenState();
}

class _IdentifyScreenState extends State<IdentifyScreen> {
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _traitController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  String? _selectedPath;
  String? _errorMessage;
  IdentificationRecord? _latestResult;
  bool _busy = false;

  Future<void> _pickImage(ImageSource source) async {
    setState(() {
      _errorMessage = null;
    });
    try {
      final file = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        imageQuality: 80,
      );
      if (file == null) return;
      final size = await file.length();
      final check = ImageValidator.validate(path: file.path, fileSizeBytes: size);
      if (!check.isValid) {
        setState(() => _errorMessage = check.errorMessage);
        return;
      }
      setState(() {
        _selectedPath = file.path;
        _latestResult = null;
      });
    } catch (_) {
      setState(() {
        _errorMessage =
            'Unable to access camera/gallery. Please check app permissions or retry.';
      });
    }
  }

  Future<void> _analyze() async {
    if (_selectedPath == null) {
      setState(() {
        _errorMessage = 'Please select or capture a snake photo first.';
      });
      return;
    }
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final record = await widget.state.runDemoIdentification(
        imagePath: _selectedPath!,
        hintTrait: _traitController.text,
        notes: _notesController.text,
      );
      setState(() => _latestResult = record);
    } catch (_) {
      setState(() => _errorMessage = 'Identification failed. Treat snake as potentially venomous.');
    } finally {
      setState(() => _busy = false);
    }
  }

  @override
  void dispose() {
    _traitController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context, widget.state.languageCode);

    return Scaffold(
      appBar: AppBar(title: Text(s.navIdentify)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: SnakeSafeTheme.cautionAmber.withOpacity(0.14),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: SnakeSafeTheme.cautionAmber),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.warning_amber_rounded, color: SnakeSafeTheme.cautionAmber),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    s.demoDisclaimer,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _pickImage(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera_outlined),
                  label: const Text('Camera'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: const Text('Gallery'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_selectedPath != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.image_outlined, color: SnakeSafeTheme.primaryGreen),
                title: const Text('Photo selected & validated'),
                subtitle: Text(_selectedPath!, maxLines: 1, overflow: TextOverflow.ellipsis),
                trailing: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() {
                    _selectedPath = null;
                    _latestResult = null;
                  }),
                ),
              ),
            ),
          const SizedBox(height: 12),
          TextField(
            controller: _traitController,
            decoration: const InputDecoration(
              labelText: 'Observed trait (optional)',
              hintText: 'e.g., hood, white bands, green, diamond spots',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _notesController,
            decoration: const InputDecoration(
              labelText: 'Notes (optional)',
              hintText: 'e.g., seen near garden wall at dusk',
            ),
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: _busy ? null : _analyze,
            child: _busy
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Run Demonstration Identification'),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Text(_errorMessage!, style: const TextStyle(color: SnakeSafeTheme.venomousRed)),
          ],
          if (_latestResult != null) ...[
            const SizedBox(height: 20),
            _ResultCard(record: _latestResult!),
          ],
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.record});
  final IdentificationRecord record;

  @override
  Widget build(BuildContext context) {
    final color = record.venomClassification == VenomClassification.venomousHigh
        ? SnakeSafeTheme.venomousRed
        : record.venomClassification == VenomClassification.nonVenomous
            ? SnakeSafeTheme.safeTeal
            : SnakeSafeTheme.cautionAmber;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(
                  backgroundColor: color.withOpacity(0.15),
                  label: Text(
                    record.venomClassification.shortLabel,
                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                ),
                if (record.isDemonstration)
                  const Chip(
                    label: Text('DEMO RESULT — NOT VERIFIED'),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              record.speciesName,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              record.scientificName,
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 8),
            Text('Estimated confidence (demo): ${record.confidencePercent}%'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: SnakeSafeTheme.venomousRed.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                record.uncertaintyNote,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Safety reminder: Never approach, touch, capture, or kill any snake based on a photo.',
              style: TextStyle(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
