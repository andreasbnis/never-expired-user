part of 'bottom_navigation_cubit.dart';

class BottomNavigationState extends Equatable {
  final BottomNavigationItem currentItem;

  const BottomNavigationState({
    required this.currentItem,
  });

  @override
  List<Object> get props => [
        currentItem,
      ];
}
