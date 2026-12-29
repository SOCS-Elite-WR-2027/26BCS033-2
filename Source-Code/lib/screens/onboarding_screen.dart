import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.onContinue});
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Center(
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: SnakeSafeTheme.primaryGreen.withOpacity(0.12),
                    shape: BoxShape.circle,
                    border: Border.all(color: SnakeSafeTheme.primaryGreen, width: 2),
                  ),
                  child: const Icon(
                    Icons.shield_outlined,
                    size: 52,
                    color: SnakeSafeTheme.primaryGreen,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'SnakeSafe',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: scheme.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Offline-first snake identification guidance, Indian snake encyclopedia, '
                'WHO snakebite first aid, and authorized rescue contacts.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SnakeSafeTheme.cautionAmber.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: SnakeSafeTheme.cautionAmber),
                ),
                child: const Text(
                  'Safety Notice: Photograph-based identification has limitations and can '
                  'never guarantee whether a snake is safe. Always keep a safe distance, '
                  'never handle or kill snakes, and call 112 / 108 for any snakebite.',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, height: 1.4),
                ),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: onContinue,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Continue without registration'),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
