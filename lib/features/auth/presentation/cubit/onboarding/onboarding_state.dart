part of 'onboarding_cubit.dart';

class OnboardingState extends Equatable {
  final OnboardingItem currentItem;

  const OnboardingState({
    required this.currentItem,
  });

  @override
  List<Object> get props => [
        currentItem,
      ];
}
