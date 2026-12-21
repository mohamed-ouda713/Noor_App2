import 'package:flutter_bloc/flutter_bloc.dart';
import 'tasbeeh_state.dart';

class TasbeehCubit extends Cubit<TasbeehState> {
  TasbeehCubit() : super(const TasbeehState());

  void increment() {
    final nextCount = state.count + 1;
    if (state.target > 0 && nextCount >= state.target) {
      emit(
        state.copyWith(
          count: 0,
          dhikrIndex: (state.dhikrIndex + 1) % TasbeehState.adhkarOrder.length,
        ),
      );
      return;
    }

    emit(state.copyWith(count: nextCount));
  }

  void setTarget(int newTarget, {bool isCustom = false}) {
    if (newTarget <= 0) return;
    emit(
      state.copyWith(
        target: newTarget,
        isCustomTarget: isCustom,
        count: state.count > newTarget ? 0 : state.count,
      ),
    );
  }

  void reset() {
    emit(state.copyWith(count: 0, dhikrIndex: 0));
  }
}
