import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class LoadingSkeletonList extends StatelessWidget {
  const LoadingSkeletonList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 5,
      itemBuilder: (context, i) => _SkeletonCard(index: i),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor = isDark
        ? Colors.white.withOpacity(0.07)
        : Colors.black.withOpacity(0.07);

    return Animate(
      effects: [
        FadeEffect(
          duration: 300.ms,
          delay: Duration(milliseconds: 50 * index),
        ),
      ],
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF252540) : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Shimmer(
                  width: 40,
                  height: 40,
                  radius: 10,
                  color: baseColor,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Shimmer(width: 120, height: 16, color: baseColor),
                    const SizedBox(height: 6),
                    _Shimmer(width: 70, height: 12, color: baseColor),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            _Shimmer(
                width: double.infinity, height: 48, color: baseColor, radius: 10),
          ],
        ),
      ),
    );
  }
}

class _Shimmer extends StatelessWidget {
  const _Shimmer({
    required this.width,
    required this.height,
    required this.color,
    this.radius = 6,
  });

  final double width;
  final double height;
  final Color color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Animate(
      onPlay: (c) => c.repeat(reverse: true),
      effects: [
        ShimmerEffect(
          duration: 1200.ms,
          color: Colors.white.withOpacity(0.1),
        ),
      ],
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
