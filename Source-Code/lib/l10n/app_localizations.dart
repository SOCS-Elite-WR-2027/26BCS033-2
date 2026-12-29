import 'package:flutter/material.dart';

class AppStrings {
  const AppStrings(this.languageCode);
  final String languageCode;

  bool get isTamil => languageCode == 'ta';

  String get appName => isTamil ? 'ஸ்நேக்சேஃப் (SnakeSafe)' : 'SnakeSafe';
  String get navHome => isTamil ? 'முகப்பு' : 'Home';
  String get navIdentify => isTamil ? 'அடையாளம்' : 'Identify';
  String get navEncyclopedia => isTamil ? 'பாம்புகள்' : 'Encyclopedia';
  String get navRescuers => isTamil ? 'மீட்போர்' : 'Rescuers';
  String get navFirstAid => isTamil ? 'முதலுதவி' : 'First Aid';

  String get emergencyBanner => isTamil
      ? 'பாம்பு கடித்தால் உடனே 112 / 108 அழைக்கவும். பாம்பைப் பிடிக்கவோ கொல்லவோ வேண்டாம்.'
      : 'Snakebite emergency? Call 112 / 108 immediately. Never handle or kill a snake.';

  String get demoDisclaimer => isTamil
      ? 'செயல்முறை விளக்க முறை (DEMO): புகைப்படம் மட்டும் பாம்பு பாதுகாப்பானது என உறுதி செய்யாது. எப்போதும் பாதுகாப்பான தூரத்தில் இருக்கவும்.'
      : 'DEMONSTRATION MODE: Photographs cannot guarantee whether a snake is safe. Always keep a safe distance and treat uncertain snakes as potentially venomous.';

  String get quickIdentify => isTamil ? 'பாம்பை அடையாளம் காண்க' : 'Identify Snake';
  String get quickFirstAid => isTamil ? 'பாம்பு கடி முதலுதவி' : 'Bite First Aid';
  String get quickRescuers => isTamil ? 'மீட்பு உதவியாளர்கள்' : 'Call Rescuer';
  String get quickReports => isTamil ? 'எனது பதிவுகள்' : 'Private Reports';
  String get quickHistory => isTamil ? 'அடையாள வரலாறு' : 'ID History';
  String get settingsTitle => isTamil ? 'அமைப்புகள்' : 'Settings';

  String get dosTitle => isTamil ? 'செய்ய வேண்டியவை' : 'DO — Immediate Actions';
  String get dontsTitle => isTamil ? 'செய்யக் கூடாதவை' : 'DO NOT — Dangerous Practices';

  static AppStrings of(BuildContext context, String code) => AppStrings(code);
}
