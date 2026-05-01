import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';

class FavoriteButton extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onPressed;

  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? AppColors.accent : AppColors.muted,
      ),
      onPressed: onPressed,
      tooltip: isFavorite ? 'Unfavorite' : 'Favorite',
    );
  }
}
