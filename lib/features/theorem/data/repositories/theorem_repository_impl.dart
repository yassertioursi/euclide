import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/theorem_selection.dart';
import '../../domain/repositories/theorem_repository.dart';
import '../datasources/theorem_local_data_source.dart';

class TheoremRepositoryImpl implements TheoremRepository {
  final TheoremLocalDataSource localDataSource;
  final int Function(DateTime) dayOfYear;

  TheoremRepositoryImpl({
    required this.localDataSource,
    required this.dayOfYear,
  });

  @override
  TheoremSelection getTodayTheorem() {
    final theorems = localDataSource.getTheorems();
    if (theorems.isEmpty) {
      throw const FormatException('No theorem data available.');
    }

    final todayIndex = _wrapIndex(
      dayOfYear(DateTime.now()) - 1,
      theorems.length,
    );

    return TheoremSelection(
      theorem: theorems[todayIndex],
      index: todayIndex,
    );
  }

  @override
  TheoremSelection getNextTheorem(int currentIndex) {
    final theorems = localDataSource.getTheorems();
    final nextIndex = _wrapIndex(currentIndex + 1, theorems.length);

    return TheoremSelection(
      theorem: theorems[nextIndex],
      index: nextIndex,
    );
  }

  @override
  TheoremSelection getPreviousTheorem(int currentIndex) {
    final theorems = localDataSource.getTheorems();
    final previousIndex = _wrapIndex(currentIndex - 1, theorems.length);

    return TheoremSelection(
      theorem: theorems[previousIndex],
      index: previousIndex,
    );
  }

  int _wrapIndex(int index, int length) {
    if (length == 0) {
      return 0;
    }
    var wrapped = index % length;
    if (wrapped < 0) {
      wrapped += length;
    }
    return wrapped;
  }
}
