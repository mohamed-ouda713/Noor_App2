import 'package:noor_app/core/constants/app_strings.dart';

class TasbeehState {
  static const List<String> adhkarOrder = [
    AppStrings.subhanAllah,
    AppStrings.alhamdulillah,
    AppStrings.allahuAkbar,
  ];

  final int count;
  final int target;
  final int dhikrIndex;
  final bool isCustomTarget;

  const TasbeehState({
    this.count = 0,
    this.target = 33,
    this.dhikrIndex = 0,
    this.isCustomTarget = false,
  });

  String get currentDhikr => adhkarOrder[dhikrIndex % adhkarOrder.length];

  double get progress => target == 0 ? 0.0 : (count / target).clamp(0.0, 1.0);

  TasbeehState copyWith({
    int? count,
    int? target,
    int? dhikrIndex,
    bool? isCustomTarget,
  }) {
    return TasbeehState(
      count: count ?? this.count,
      target: target ?? this.target,
      dhikrIndex: dhikrIndex ?? this.dhikrIndex,
      isCustomTarget: isCustomTarget ?? this.isCustomTarget,
    );
  }
}
