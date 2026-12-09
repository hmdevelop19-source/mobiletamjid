import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppNetworkAvatar extends StatelessWidget {
  final String url;
  final String fallbackInitials;
  final double size;
  final double borderRadius;
  final Border? border;

  const AppNetworkAvatar({
    super.key,
    required this.url,
    required this.fallbackInitials,
    this.size = 48,
    this.borderRadius = 12,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        border: border,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryContainer, AppColors.tertiaryContainer],
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Center(
              child: Text(
                fallbackInitials,
                style: TextStyle(
                  color: AppColors.onPrimary,
                  fontSize: size * 0.38,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: SizedBox(
                width: size * 0.4,
                height: size * 0.4,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primaryFixed,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
