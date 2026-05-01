import 'package:flutter/material.dart';

import '../../domain/entities/theorem.dart';
import 'theorem_diagram.dart';
import 'theorem_text.dart';

class TheoremCard extends StatelessWidget {
  final Theorem theorem;

  const TheoremCard({
    super.key,
    required this.theorem,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(0.08, 0.02),
          end: Offset.zero,
        ).animate(animation);

        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offsetAnimation, child: child),
        );
      },
      child: Container(
        key: ValueKey(theorem.id),
        constraints: const BoxConstraints(maxWidth: 520),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TheoremDiagram(imageKey: theorem.imagePath),
            const SizedBox(height: 28),
            TheoremText(theorem: theorem),
          ],
        ),
      ),
    );
  }
}
