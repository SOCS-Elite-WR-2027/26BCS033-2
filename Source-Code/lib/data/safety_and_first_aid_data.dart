class SafetyGuideSection {
  const SafetyGuideSection({
    required this.title,
    required this.iconName,
    required this.steps,
  });

  final String title;
  final String iconName;
  final List<String> steps;
}

const List<SafetyGuideSection> kEncounterSafetySections = [
  SafetyGuideSection(
    title: 'Inside Houses',
    iconName: 'home',
    steps: [
      'Stay calm and slowly move everyone (children and pets) out of the room.',
      'Close the door softly and place a rolled towel along the bottom gap.',
      'Keep a safe distance and avoid shining harsh lights or cornering the snake.',
      'Call an authorized local wildlife rescuer or forest department helpline.',
      'Never attempt to sweep, trap, or kill the snake.',
    ],
  ),
  SafetyGuideSection(
    title: 'Gardens & Yards',
    iconName: 'yard',
    steps: [
      'Do not walk barefoot, especially after rain or at dusk.',
      'Keep grass trimmed and clear piles of bricks, firewood, and leaf litter.',
      'Use a stick only to tap the ground ahead—never to poke a snake.',
      'Give the snake an unobstructed path to move away safely.',
    ],
  ),
  SafetyGuideSection(
    title: 'Agricultural Areas',
    iconName: 'agriculture',
    steps: [
      'Wear closed ankle-high boots and thick trousers in fields.',
      'Use a bright torch when irrigating or walking at night.',
      'Check grain sacks, irrigation pipes, and burrows visually before reaching in.',
      'Avoid killing rat snakes—they naturally protect crops from rodents.',
    ],
  ),
  SafetyGuideSection(
    title: 'Public Spaces',
    iconName: 'public',
    steps: [
      'Alert nearby bystanders quietly so they do not crowd or panic the snake.',
      'Keep pets on a leash and children well back (at least 3–5 meters).',
      'Contact local authorities or authorized wildlife rescue teams.',
    ],
  ),
];

const List<String> kFirstAidDos = [
  'Call emergency medical services immediately (India: 112 or 108).',
  'Keep the bitten person calm, reassured, and completely still to slow venom spread.',
  'Immobilize the bitten limb with a clean splint or sling, kept at or slightly below heart level.',
  'Remove tight rings, watches, bracelets, anklets, or tight clothing before swelling starts.',
  'Transport the patient immediately to the nearest hospital with antivenom facilities.',
  'Note the time of the bite and any symptoms (swelling, drooping eyelids, breathing difficulty).',
];

const List<String> kFirstAidDonts = [
  'DO NOT cut the wound or make incisions.',
  'DO NOT attempt to suck out venom with your mouth or a device.',
  'DO NOT apply tight tourniquets, ropes, or electric shock.',
  'DO NOT apply ice, herbs, turmeric, or traditional remedies to the wound.',
  'DO NOT attempt to catch, chase, or kill the snake to bring it to the hospital.',
  'DO NOT delay hospital transport to identify the snake species.',
];

const String kFirstAidSourceNote =
    'Based on World Health Organization (WHO) Guidelines for the Management of Snakebites and '
    'Indian Ministry of Health & Family Welfare (MoHFW) Standard Treatment Guidelines. '
    'This guide does NOT replace professional medical treatment or antivenom decisions.';
