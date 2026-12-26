enum FocusPeriod { thisWeek, lastWeek }

class DailyFocusEntry {
  const DailyFocusEntry({
    required this.dayLabel,
    required this.minutes,
    this.isWeekend = false,
    this.isToday = false,
  });

  final String dayLabel;
  final int minutes;
  final bool isWeekend;
  final bool isToday;

  String get formattedDuration {
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    if (hours == 0) return '${mins}m';
    if (mins == 0) return '${hours}h';
    return '${hours}h${mins}m';
  }
}

class AppUsageEntry {
  const AppUsageEntry({
    required this.id,
    required this.name,
    required this.minutesToday,
    required this.brandColorValue,
    this.isMutedDuringFocus = true,
  });

  final String id;
  final String name;
  final int minutesToday;
  final int brandColorValue;
  final bool isMutedDuringFocus;

  String get formattedUsage {
    final hours = minutesToday ~/ 60;
    final mins = minutesToday % 60;
    if (hours == 0) return '${mins}m';
    if (mins == 0) return '${hours}h';
    return '${hours}h ${mins}m';
  }

  AppUsageEntry copyWith({bool? isMutedDuringFocus}) {
    return AppUsageEntry(
      id: id,
      name: name,
      minutesToday: minutesToday,
      brandColorValue: brandColorValue,
      isMutedDuringFocus: isMutedDuringFocus ?? this.isMutedDuringFocus,
    );
  }
}

const List<int> kFocusPresetMinutes = [15, 25, 45, 60];

const List<DailyFocusEntry> kThisWeekFocusEntries = [
  DailyFocusEntry(dayLabel: 'SUN', minutes: 150, isWeekend: true),
  DailyFocusEntry(dayLabel: 'MON', minutes: 210),
  DailyFocusEntry(dayLabel: 'TUE', minutes: 300),
  DailyFocusEntry(dayLabel: 'WED', minutes: 180),
  DailyFocusEntry(dayLabel: 'THU', minutes: 240),
  DailyFocusEntry(dayLabel: 'FRI', minutes: 270, isToday: true),
  DailyFocusEntry(dayLabel: 'SAT', minutes: 120, isWeekend: true),
];

const List<DailyFocusEntry> kLastWeekFocusEntries = [
  DailyFocusEntry(dayLabel: 'SUN', minutes: 90, isWeekend: true),
  DailyFocusEntry(dayLabel: 'MON', minutes: 180),
  DailyFocusEntry(dayLabel: 'TUE', minutes: 240),
  DailyFocusEntry(dayLabel: 'WED', minutes: 270),
  DailyFocusEntry(dayLabel: 'THU', minutes: 195),
  DailyFocusEntry(dayLabel: 'FRI', minutes: 210),
  DailyFocusEntry(dayLabel: 'SAT', minutes: 150, isWeekend: true),
];

const List<AppUsageEntry> kDefaultAppUsageEntries = [
  AppUsageEntry(
    id: 'instagram',
    name: 'Instagram',
    minutesToday: 240,
    brandColorValue: 0xFFE1306C,
  ),
  AppUsageEntry(
    id: 'twitter',
    name: 'Twitter',
    minutesToday: 180,
    brandColorValue: 0xFF1DA1F2,
  ),
  AppUsageEntry(
    id: 'facebook',
    name: 'Facebook',
    minutesToday: 60,
    brandColorValue: 0xFF1877F2,
  ),
  AppUsageEntry(
    id: 'telegram',
    name: 'Telegram',
    minutesToday: 30,
    brandColorValue: 0xFF26A5E4,
  ),
  AppUsageEntry(
    id: 'gmail',
    name: 'Gmail',
    minutesToday: 45,
    brandColorValue: 0xFFEA4335,
  ),
];
