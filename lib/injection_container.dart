import 'package:get_it/get_it.dart';

import 'core/utils/date_utils.dart';
import 'features/theorem/data/datasources/theorem_local_data_source.dart';
import 'features/theorem/data/repositories/theorem_repository_impl.dart';
import 'features/theorem/domain/repositories/theorem_repository.dart';
import 'features/theorem/domain/usecases/get_next_theorem.dart';
import 'features/theorem/domain/usecases/get_previous_theorem.dart';
import 'features/theorem/domain/usecases/get_today_theorem.dart';
import 'features/theorem/presentation/bloc/theorem_bloc.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  getIt
    ..registerLazySingleton<TheoremLocalDataSource>(
      () => TheoremLocalDataSourceImpl(),
    )
    ..registerLazySingleton<TheoremRepository>(
      () => TheoremRepositoryImpl(
        localDataSource: getIt(),
        dayOfYear: dayOfYear,
      ),
    )
    ..registerLazySingleton(() => GetTodayTheorem(getIt()))
    ..registerLazySingleton(() => GetNextTheorem(getIt()))
    ..registerLazySingleton(() => GetPreviousTheorem(getIt()))
    ..registerFactory(
      () => TheoremBloc(
        getTodayTheorem: getIt(),
        getNextTheorem: getIt(),
        getPreviousTheorem: getIt(),
      ),
    );
}
