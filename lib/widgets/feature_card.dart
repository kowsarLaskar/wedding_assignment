import 'package:assignment_wedding_venue/utils/app_theme.dart';
import 'package:flutter/material.dart';

class FeatureCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;
  final Gradient gradient;

  const FeatureCard({
    super.key,
    required this.title,
    required this.iconPath,
    required this.onTap,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(18),
          // A subtle, glossy border for a modern look
          border: Border.all(color: AppTheme.white.withOpacity(0.5), width: 1),
          boxShadow: [
            // A softer, more modern shadow
            BoxShadow(
              color: AppTheme.accent.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: -2,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              iconPath,
              // Adjusted size for the 4-column layout
              height: 28,
              width: 28,
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: AppTheme.textTheme.bodyLarge?.copyWith(
                // Adjusted font size for the smaller cards
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppTheme.textDark.withOpacity(0.9),
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
