import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'data_changed_state.dart';

part 'data_changed_cubit.freezed.dart';

class DataChangedCubit extends Cubit<DataChangedState> {
  DataChangedCubit() : super(const DataChangedState());

  void notifyChanged() {
    emit(state.copyWith(version: state.version + 1));
  }
}
