import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class VerificationBadge extends StatelessWidget {
  final bool isVerified;
  final VoidCallback? onTap;

  const VerificationBadge({
    super.key,
    required this.isVerified,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isVerified
              ? AppColors.success.withAlpha(25)
              : AppColors.warning.withAlpha(25),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isVerified
                ? AppColors.success.withAlpha(128)
                : AppColors.warning.withAlpha(128),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isVerified ? Icons.verified_rounded : Icons.info_outline_rounded,
              size: 16,
              color: isVerified ? AppColors.success : AppColors.warning,
            ),
            const SizedBox(width: 6),
            Text(
              isVerified ? 'Verified' : 'Get Verified',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isVerified ? AppColors.success : AppColors.warning,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
