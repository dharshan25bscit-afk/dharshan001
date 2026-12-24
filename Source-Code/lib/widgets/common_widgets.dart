import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ShieldaLogo extends StatelessWidget {
  final double size;
  final bool light;

  const ShieldaLogo({
    super.key,
    this.size = 36,
    this.light = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: light ? AppColors.pureWhite.withValues(alpha: 0.18) : AppColors.skyTint,
        borderRadius: BorderRadius.circular(size * 0.28),
        border: Border.all(
          color: light ? AppColors.pureWhite.withValues(alpha: 0.35) : AppColors.borderBlue,
        ),
      ),
      child: Icon(
        Icons.verified_user_rounded,
        size: size * 0.58,
        color: light ? AppColors.pureWhite : AppColors.primaryBlue,
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: -0.2,
            ),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.secondary,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class InfoCallout extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final Color backgroundColor;
  final Color accentColor;

  const InfoCallout({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    required this.backgroundColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accentColor.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: const TextStyle(
                    color: AppColors.deepNavy,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
