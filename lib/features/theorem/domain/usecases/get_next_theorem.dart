import '../../../../core/usecases/usecase.dart';
import '../entities/theorem_selection.dart';
import '../repositories/theorem_repository.dart';
import 'theorem_index_params.dart';

class GetNextTheorem extends UseCase<TheoremSelection, TheoremIndexParams> {
  final TheoremRepository repository;

  const GetNextTheorem(this.repository);

  @override
  TheoremSelection call(TheoremIndexParams params) {
    return repository.getNextTheorem(params.currentIndex);
  }
}
