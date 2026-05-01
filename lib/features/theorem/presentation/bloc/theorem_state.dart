import 'package:equatable/equatable.dart';

import '../../domain/entities/theorem.dart';

enum TheoremStatus { initial, loading, loaded, failure }

class TheoremState extends Equatable {
  final TheoremStatus status;
  final Theorem? theorem;
  final int index;
  final Set<String> favorites;
  final String? errorMessage;

  const TheoremState({
    this.status = TheoremStatus.initial,
    this.theorem,
    this.index = 0,
    this.favorites = const {},
    this.errorMessage,
  });

  bool isFavorite(String id) => favorites.contains(id);

  TheoremState copyWith({
    TheoremStatus? status,
    Theorem? theorem,
    int? index,
    Set<String>? favorites,
    String? errorMessage,
  }) {
    return TheoremState(
      status: status ?? this.status,
      theorem: theorem ?? this.theorem,
      index: index ?? this.index,
      favorites: favorites ?? this.favorites,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, theorem, index, favorites, errorMessage];
}
