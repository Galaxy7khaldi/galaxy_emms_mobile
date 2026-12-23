import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/models/page_item_model.dart';

class DotsSection extends StatelessWidget {
  const DotsSection({
    super.key,
    required this.currentPage,
  });

  final int currentPage;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        pageItems.length,
        (index) {
          final isActive = currentPage == index;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: isActive ? 28 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: isActive
                  ? colorScheme.primary
                  : colorScheme.primary.withValues(alpha: 0.20),
              borderRadius: BorderRadius.circular(100),
            ),
          );
        },
      ),
    );
  }
}
