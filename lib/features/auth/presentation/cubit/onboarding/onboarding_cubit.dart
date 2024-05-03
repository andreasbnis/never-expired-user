import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/onboarding_item_parsing.dart';

part 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit()
      : super(const OnboardingState(
          currentItem: OnboardingItem.first,
        ));

  void onChanged(int index) {
    if (index < OnboardingItem.values.length) {
      if (index < state.currentItem.index) {
        // previous
        previous();
      } else {
        // next
        next();
      }
    }
  }

  void next() {
    final nextIndex = state.currentItem.index + 1;

    if (nextIndex < OnboardingItem.values.length) {
      emit(OnboardingState(
        currentItem: OnboardingItem.values[nextIndex],
      ));
    }
  }

  void previous() {
    final previousIndex = state.currentItem.index - 1;

    if (previousIndex >= 0) {
      emit(OnboardingState(
        currentItem: OnboardingItem.values[previousIndex],
      ));
    }
  }
}
