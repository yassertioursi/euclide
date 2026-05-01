import 'package:flutter/material.dart';

import '../../domain/entities/theorem.dart';

class TheoremText extends StatelessWidget {
  final Theorem theorem;

  const TheoremText({
    super.key,
    required this.theorem,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          theorem.title,
          style: theme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          theorem.description,
          style: theme.bodyLarge,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
