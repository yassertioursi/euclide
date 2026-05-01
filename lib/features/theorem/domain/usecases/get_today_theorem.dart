import '../../../../core/usecases/usecase.dart';
import '../entities/theorem_selection.dart';
import '../repositories/theorem_repository.dart';

class GetTodayTheorem extends UseCase<TheoremSelection, NoParams> {
  final TheoremRepository repository;

  const GetTodayTheorem(this.repository);

  @override
  TheoremSelection call(NoParams params) {
    return repository.getTodayTheorem();
  }
}
