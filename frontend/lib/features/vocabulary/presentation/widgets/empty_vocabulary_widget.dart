import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/app_theme.dart';

class EmptyVocabularyWidget extends StatelessWidget {
  const EmptyVocabularyWidget({super.key, required this.onAddTapped});

  final VoidCallback onAddTapped;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.extension<AppColors>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Illustration
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: appColors.tagBackground,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.menu_book_outlined,
                size: 56,
                color: appColors.primaryGreen.withOpacity(0.6),
              ),
            )
                .animate()
                .fadeIn(duration: 600.ms)
                .scaleXY(begin: 0.8, duration: 600.ms, curve: Curves.elasticOut),
            const Gap(24),
            Text(
              'Your vocabulary is empty',
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            )
                .animate(delay: 200.ms)
                .fadeIn(duration: 400.ms)
                .slideY(begin: 0.2, duration: 400.ms),
            const Gap(8),
            Text(
              "Start building your word collection\nand master new languages.",
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
              ),
              textAlign: TextAlign.center,
            )
                .animate(delay: 300.ms)
                .fadeIn(duration: 400.ms)
                .slideY(begin: 0.2, duration: 400.ms),
            const Gap(32),
            FilledButton.icon(
              onPressed: onAddTapped,
              icon: const Icon(Icons.add_rounded, size: 20),
              label: Text(
                'Add Your First Word',
                style: GoogleFonts.dmSans(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: appColors.primaryGreen,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            )
                .animate(delay: 450.ms)
                .fadeIn(duration: 400.ms)
                .slideY(begin: 0.2, duration: 400.ms),
          ],
        ),
      ),
    );
  }
}
