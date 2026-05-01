import 'package:bloc/bloc.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_next_theorem.dart';
import '../../domain/usecases/get_previous_theorem.dart';
import '../../domain/usecases/get_today_theorem.dart';
import '../../domain/usecases/theorem_index_params.dart';
import 'theorem_event.dart';
import 'theorem_state.dart';

class TheoremBloc extends Bloc<TheoremEvent, TheoremState> {
  final GetTodayTheorem getTodayTheorem;
  final GetNextTheorem getNextTheorem;
  final GetPreviousTheorem getPreviousTheorem;

  TheoremBloc({
    required this.getTodayTheorem,
    required this.getNextTheorem,
    required this.getPreviousTheorem,
  }) : super(const TheoremState()) {
    on<TheoremLoadToday>(_onLoadToday);
    on<TheoremNextRequested>(_onNextRequested);
    on<TheoremPreviousRequested>(_onPreviousRequested);
    on<TheoremFavoriteToggled>(_onFavoriteToggled);
  }

  void _onLoadToday(TheoremLoadToday event, Emitter<TheoremState> emit) {
    emit(state.copyWith(status: TheoremStatus.loading));
    try {
      final selection = getTodayTheorem(const NoParams());
      emit(
        state.copyWith(
          status: TheoremStatus.loaded,
          theorem: selection.theorem,
          index: selection.index,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: TheoremStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void _onNextRequested(
    TheoremNextRequested event,
    Emitter<TheoremState> emit,
  ) {
    try {
      final selection =
          getNextTheorem(TheoremIndexParams(state.index));
      emit(
        state.copyWith(
          status: TheoremStatus.loaded,
          theorem: selection.theorem,
          index: selection.index,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: TheoremStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void _onPreviousRequested(
    TheoremPreviousRequested event,
    Emitter<TheoremState> emit,
  ) {
    try {
      final selection =
          getPreviousTheorem(TheoremIndexParams(state.index));
      emit(
        state.copyWith(
          status: TheoremStatus.loaded,
          theorem: selection.theorem,
          index: selection.index,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: TheoremStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  void _onFavoriteToggled(
    TheoremFavoriteToggled event,
    Emitter<TheoremState> emit,
  ) {
    final updated = Set<String>.from(state.favorites);
    if (updated.contains(event.theoremId)) {
      updated.remove(event.theoremId);
    } else {
      updated.add(event.theoremId);
    }

    emit(state.copyWith(favorites: updated));
  }
}
