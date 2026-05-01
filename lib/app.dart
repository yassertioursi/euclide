import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/utils/app_theme.dart';
import 'features/theorem/presentation/bloc/theorem_bloc.dart';
import 'features/theorem/presentation/bloc/theorem_event.dart';
import 'features/theorem/presentation/pages/theorem_page.dart';
import 'injection_container.dart';

class EuclideApp extends StatelessWidget {
  const EuclideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<TheoremBloc>()..add(TheoremLoadToday()),
      child: MaterialApp(
        title: 'Euclide',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const TheoremPage(),
      ),
    );
  }
}
