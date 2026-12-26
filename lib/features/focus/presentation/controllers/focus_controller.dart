import 'dart:async';

import 'package:get/get.dart';

import '../../domain/entities/focus_stats.dart';

class FocusController extends GetxController {
  final RxInt selectedPresetMinutes = 25.obs;
  final RxInt remainingSeconds = (25 * 60).obs;
  final RxBool isFocusing = false.obs;
  final Rx<FocusPeriod> selectedPeriod = FocusPeriod.thisWeek.obs;
  final RxInt selectedBarIndex = 5.obs;
  final RxList<AppUsageEntry> appUsage = <AppUsageEntry>[
    ...kDefaultAppUsageEntries,
  ].obs;

  Timer? _timer;

  int get totalPresetSeconds => selectedPresetMinutes.value * 60;

  double get progress {
    final total = totalPresetSeconds;
    if (total <= 0) return 0;
    return ((total - remainingSeconds.value) / total).clamp(0.0, 1.0);
  }

  String get formattedTimer {
    final total = remainingSeconds.value;
    final minutes = (total ~/ 60).toString().padLeft(2, '0');
    final seconds = (total % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  List<DailyFocusEntry> get dailyEntries =>
      selectedPeriod.value == FocusPeriod.thisWeek
      ? kThisWeekFocusEntries
      : kLastWeekFocusEntries;

  String get formattedWeeklyTotal {
    final totalMinutes = dailyEntries.fold<int>(
      0,
      (sum, entry) => sum + entry.minutes,
    );
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    return mins == 0 ? '${hours}h total' : '${hours}h ${mins}m total';
  }

  void selectPreset(int minutes) {
    if (isFocusing.value) return;
    selectedPresetMinutes.value = minutes;
    remainingSeconds.value = minutes * 60;
  }

  void toggleFocus() {
    if (isFocusing.value) {
      stopFocusing();
      return;
    }
    startFocusing();
  }

  void startFocusing() {
    if (isFocusing.value) return;
    if (remainingSeconds.value <= 0) {
      remainingSeconds.value = totalPresetSeconds;
    }
    isFocusing.value = true;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  void tick() {
    if (!isFocusing.value) return;
    if (remainingSeconds.value <= 1) {
      remainingSeconds.value = 0;
      stopFocusing(resetTimer: false);
      return;
    }
    remainingSeconds.value -= 1;
  }

  void stopFocusing({bool resetTimer = true}) {
    _timer?.cancel();
    _timer = null;
    isFocusing.value = false;
    if (resetTimer) {
      remainingSeconds.value = totalPresetSeconds;
    }
  }

  void setPeriod(FocusPeriod period) {
    selectedPeriod.value = period;
    selectedBarIndex.value = period == FocusPeriod.thisWeek ? 5 : 3;
  }

  void selectBar(int index) {
    if (index < 0 || index >= dailyEntries.length) return;
    selectedBarIndex.value = index;
  }

  void toggleAppMute(String appId) {
    final index = appUsage.indexWhere((item) => item.id == appId);
    if (index == -1) return;
    final current = appUsage[index];
    appUsage[index] = current.copyWith(
      isMutedDuringFocus: !current.isMutedDuringFocus,
    );
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
