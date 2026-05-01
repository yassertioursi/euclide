import '../entities/theorem_selection.dart';

abstract class TheoremRepository {
  TheoremSelection getTodayTheorem();
  TheoremSelection getNextTheorem(int currentIndex);
  TheoremSelection getPreviousTheorem(int currentIndex);
}
