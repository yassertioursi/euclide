import 'package:equatable/equatable.dart';

abstract class TheoremEvent extends Equatable {
  const TheoremEvent();

  @override
  List<Object?> get props => [];
}

class TheoremLoadToday extends TheoremEvent {
  const TheoremLoadToday();
}

class TheoremNextRequested extends TheoremEvent {
  const TheoremNextRequested();
}

class TheoremPreviousRequested extends TheoremEvent {
  const TheoremPreviousRequested();
}

class TheoremFavoriteToggled extends TheoremEvent {
  final String theoremId;

  const TheoremFavoriteToggled(this.theoremId);

  @override
  List<Object?> get props => [theoremId];
}
