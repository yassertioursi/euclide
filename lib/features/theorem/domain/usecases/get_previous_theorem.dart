import '../../../../core/usecases/usecase.dart';
import '../entities/theorem_selection.dart';
import '../repositories/theorem_repository.dart';
import 'theorem_index_params.dart';

class GetPreviousTheorem extends UseCase<TheoremSelection, TheoremIndexParams> {
  final TheoremRepository repository;

  const GetPreviousTheorem(this.repository);

  @override
  TheoremSelection call(TheoremIndexParams params) {
    return repository.getPreviousTheorem(params.currentIndex);
  }
}
