import 'package:equatable/equatable.dart';

import 'theorem.dart';

class TheoremSelection extends Equatable {
  final Theorem theorem;
  final int index;

  const TheoremSelection({
    required this.theorem,
    required this.index,
  });

  @override
  List<Object?> get props => [theorem, index];
}
