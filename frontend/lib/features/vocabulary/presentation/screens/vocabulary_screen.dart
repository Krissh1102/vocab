import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../bloc/vocabulary_bloc.dart';
import '../widgets/word_card.dart';
import '../widgets/add_word_sheet.dart';
import '../widgets/empty_vocabulary_widget.dart';
import '../widgets/error_vocabulary_widget.dart';
import '../widgets/loading_skeleton.dart';
import '../../../../core/theme/app_theme.dart';

class VocabularyScreen extends StatelessWidget {
  const VocabularyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<VocabularyBloc, VocabularyState>(
          builder: (context, state) {
            return RefreshIndicator(
              color: appColors.primaryGreen,
              onRefresh: () async {
                context.read<VocabularyBloc>().add(const RefreshWordsEvent());
                // Wait for state change
                await Future.delayed(const Duration(milliseconds: 800));
              },
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  _VocabAppBar(state: state),
                  _buildBody(context, state),
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: _AddFab(),
    );
  }

  Widget _buildBody(BuildContext context, VocabularyState state) {
    if (state is VocabularyLoading || state is VocabularyInitial) {
      return const SliverFillRemaining(child: LoadingSkeletonList());
    }

    if (state is VocabularyError) {
      return SliverFillRemaining(
        child: ErrorVocabularyWidget(
          message: state.message,
          onRetry: () =>
              context.read<VocabularyBloc>().add(const LoadWordsEvent()),
        ),
      );
    }

    final words = switch (state) {
      VocabularyLoaded(words: final w) => w,
      VocabularyRefreshing(words: final w) => w,
      WordAdding(words: final w) => w,
      WordAddSuccess(words: final w) => w,
      WordAddError(words: final w) => w,
      _ => <dynamic>[],
    };

    if (words.isEmpty) {
      return SliverFillRemaining(
        child: EmptyVocabularyWidget(
          onAddTapped: () => AddWordSheet.show(context),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
      sliver: SliverList.builder(
        itemCount: words.length,
        itemBuilder: (context, i) => WordCard(
          word: words[i],
          index: i,
        ),
      ),
    );
  }
}

class _VocabAppBar extends StatelessWidget {
  const _VocabAppBar({required this.state});
  final VocabularyState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.extension<AppColors>()!;
    final isDark = theme.brightness == Brightness.dark;

    final wordCount = switch (state) {
      VocabularyLoaded(words: final w) => w.length,
      VocabularyRefreshing(words: final w) => w.length,
      WordAdding(words: final w) => w.length,
      WordAddSuccess(words: final w) => w.length,
      WordAddError(words: final w) => w.length,
      _ => null,
    };

    return SliverAppBar(
      expandedHeight: 130,
      collapsedHeight: 70,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'My Vocabulary',
              style: GoogleFonts.playfairDisplay(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : const Color(0xFF1A1A2E),
              ),
            ),
            if (wordCount != null) ...[
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: appColors.primaryGreen.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$wordCount',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: appColors.primaryGreen,
                    ),
                  ),
                ),
              ),
            ],
          ],
        )
            .animate()
            .fadeIn(duration: 400.ms)
            .slideX(begin: -0.1, duration: 400.ms),
      ),
    );
  }
}

class _AddFab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appColors = Theme.of(context).extension<AppColors>()!;

    return FloatingActionButton.extended(
      onPressed: () => AddWordSheet.show(context),
      backgroundColor: appColors.primaryGreen,
      foregroundColor: Colors.white,
      elevation: 4,
      icon: const Icon(Icons.add_rounded),
      label: Text(
        'Add Word',
        style: GoogleFonts.dmSans(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    )
        .animate()
        .fadeIn(duration: 600.ms, delay: 300.ms)
        .slideY(begin: 0.3, duration: 500.ms, curve: Curves.easeOut);
  }
}
