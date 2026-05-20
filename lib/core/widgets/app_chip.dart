import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color? labelColor;

  const AppChip({
    super.key,
    required this.icon,
    required this.label,
    this.color = AppColors.textSecondary,
    this.labelColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveLabelColor = labelColor ?? color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: effectiveLabelColor,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}
