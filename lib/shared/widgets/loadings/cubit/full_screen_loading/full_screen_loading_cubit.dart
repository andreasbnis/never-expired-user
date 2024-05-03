import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'full_screen_loading_state.dart';

class FullScreenLoadingCubit extends Cubit<FullScreenLoadingState> {
  FullScreenLoadingCubit() : super(HideFullScreenLoading());

  void show() {
    emit(ShowFullScreenLoading());
  }

  void hide() {
    emit(HideFullScreenLoading());
  }
}
