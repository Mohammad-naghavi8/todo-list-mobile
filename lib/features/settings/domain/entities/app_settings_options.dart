class AppAccentOption {
  const AppAccentOption({
    required this.id,
    required this.name,
    required this.colorValue,
  });

  final String id;
  final String name;
  final int colorValue;
}

class AppTypographyOption {
  const AppTypographyOption({
    required this.id,
    required this.label,
    required this.description,
    required this.scaleFactor,
  });

  final String id;
  final String label;
  final String description;
  final double scaleFactor;
}

class AppLanguageOption {
  const AppLanguageOption({
    required this.code,
    required this.name,
    required this.nativeName,
  });

  final String code;
  final String name;
  final String nativeName;
}

const List<AppAccentOption> kAppAccentOptions = [
  AppAccentOption(id: 'violet', name: 'UpTodo Violet', colorValue: 0xFF8875FF),
  AppAccentOption(id: 'blue', name: 'Ocean Blue', colorValue: 0xFF4D96FF),
  AppAccentOption(id: 'emerald', name: 'Emerald', colorValue: 0xFF34D399),
  AppAccentOption(id: 'coral', name: 'Coral Rose', colorValue: 0xFFFF6B8A),
  AppAccentOption(id: 'amber', name: 'Amber Gold', colorValue: 0xFFFBBF24),
  AppAccentOption(id: 'cyan', name: 'Electric Cyan', colorValue: 0xFF38BDF8),
];

const List<AppTypographyOption> kAppTypographyOptions = [
  AppTypographyOption(
    id: 'compact',
    label: 'Compact',
    description: 'Tighter sizing for more tasks on screen',
    scaleFactor: 0.92,
  ),
  AppTypographyOption(
    id: 'default',
    label: 'Default',
    description: 'Balanced readability and density',
    scaleFactor: 1.0,
  ),
  AppTypographyOption(
    id: 'comfortable',
    label: 'Comfortable',
    description: 'Slightly larger, relaxed text',
    scaleFactor: 1.08,
  ),
  AppTypographyOption(
    id: 'large',
    label: 'Large',
    description: 'Maximum legibility across all screens',
    scaleFactor: 1.16,
  ),
];

const List<AppLanguageOption> kAppLanguageOptions = [
  AppLanguageOption(code: 'en', name: 'English', nativeName: 'English'),
  AppLanguageOption(code: 'fa', name: 'Persian', nativeName: 'فارسی'),
  AppLanguageOption(code: 'es', name: 'Spanish', nativeName: 'Español'),
  AppLanguageOption(code: 'de', name: 'German', nativeName: 'Deutsch'),
  AppLanguageOption(code: 'fr', name: 'French', nativeName: 'Français'),
];
