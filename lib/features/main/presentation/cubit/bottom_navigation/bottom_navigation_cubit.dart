import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../shared/extensions/bottom_navigation_item_parsing.dart';

part 'bottom_navigation_state.dart';

class BottomNavigationCubit extends Cubit<BottomNavigationState> {
  BottomNavigationCubit()
      : super(
          const BottomNavigationState(
            currentItem: BottomNavigationItem.home,
          ),
        );

  void onChanged(BottomNavigationItem selectedItem) {
    emit(
      BottomNavigationState(
        currentItem: selectedItem,
      ),
    );
  }
}
