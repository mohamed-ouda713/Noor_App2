class PrayerSlot {
  const PrayerSlot(this.name, this.time);
  final String name;
  final String time;
}

class PrayerSchedule {
  const PrayerSchedule({
    required this.prayers,
    required this.activeIndex,
    required this.nextPrayerName,
    required this.remaining,
  });

  final List<PrayerSlot> prayers;
  final int activeIndex; // -1 if all prayers for today have passed
  final String nextPrayerName;
  final Duration remaining;
}

PrayerSchedule buildPrayerSchedule({
  required Map<String, DateTime>
  todayTimes, // e.g. Fajr, Dhuhr, Asr, Maghrib, Isha
  required DateTime now,
  required String Function(DateTime) formatTime,
}) {
  final orderedKeys = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
  final arabicNames = {
    'Fajr': 'الفجر',
    'Dhuhr': 'الظهر',
    'Asr': 'العصر',
    'Maghrib': 'المغرب',
    'Isha': 'العشاء',
  };

  final prayers = <PrayerSlot>[];
  int nextIndex = -1;

  for (var i = 0; i < orderedKeys.length; i++) {
    final key = orderedKeys[i];
    final time = todayTimes[key]!;
    prayers.add(PrayerSlot(arabicNames[key]!, formatTime(time)));

    if (nextIndex == -1 && time.isAfter(now)) {
      nextIndex = i;
    }
  }

  if (nextIndex != -1) {
    final nextTime = todayTimes[orderedKeys[nextIndex]]!;
    return PrayerSchedule(
      prayers: prayers,
      activeIndex: nextIndex,
      nextPrayerName: prayers[nextIndex].name,
      remaining: nextTime.difference(now),
    );
  }

  // After Isha: either highlight Isha (index 4) or point to tomorrow's Fajr
  return PrayerSchedule(
    prayers: prayers,
    activeIndex: 4,
    nextPrayerName: prayers.first.name,
    remaining: Duration.zero,
  );
}
