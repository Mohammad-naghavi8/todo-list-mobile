abstract final class TaskDateFormatter {
  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> _fullMonths = [
    'JANUARY',
    'FEBRUARY',
    'MARCH',
    'APRIL',
    'MAY',
    'JUNE',
    'JULY',
    'AUGUST',
    'SEPTEMBER',
    'OCTOBER',
    'NOVEMBER',
    'DECEMBER',
  ];

  static String formatDueLabel(DateTime dateTime, {DateTime? now}) {
    final reference = now ?? DateTime.now();
    final today = DateTime(reference.year, reference.month, reference.day);
    final target = DateTime(dateTime.year, dateTime.month, dateTime.day);
    final dayDiff = target.difference(today).inDays;

    final timePart =
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';

    if (dayDiff == 0) return 'Today At $timePart';
    if (dayDiff == 1) return 'Tomorrow At $timePart';
    if (dayDiff == -1) return 'Yesterday At $timePart';

    final month = _months[dateTime.month - 1];
    return '$month ${dateTime.day} At $timePart';
  }

  static String monthHeading(int month) => _fullMonths[month - 1];
}
