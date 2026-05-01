import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../bloc/theorem_bloc.dart';
import '../bloc/theorem_event.dart';
import '../bloc/theorem_state.dart';
import '../widgets/favorite_button.dart';
import '../widgets/theorem_card.dart';

class TheoremPage extends StatelessWidget {
  const TheoremPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<TheoremBloc, TheoremState>(
          builder: (context, state) {
            if (state.status == TheoremStatus.failure) {
              return Center(
                child: Text(
                  state.errorMessage ?? 'Unable to load theorem.',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              );
            }

            if (state.status == TheoremStatus.loading ||
                state.theorem == null) {
              return const Center(child: CircularProgressIndicator());
            }

            final theorem = state.theorem!;
            final isFavorite = state.isFavorite(theorem.id);

            return GestureDetector(
              onHorizontalDragEnd: (details) {
                final velocity = details.primaryVelocity ?? 0;
                if (velocity < -50) {
                  context.read<TheoremBloc>().add(const TheoremNextRequested());
                } else if (velocity > 50) {
                  context
                      .read<TheoremBloc>()
                      .add(const TheoremPreviousRequested());
                }
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.background,
                      AppColors.surface,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: FavoriteButton(
                        isFavorite: isFavorite,
                        onPressed: () {
                          context
                              .read<TheoremBloc>()
                              .add(TheoremFavoriteToggled(theorem.id));
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: Center(
                        child: TheoremCard(theorem: theorem),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Swipe to explore',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
