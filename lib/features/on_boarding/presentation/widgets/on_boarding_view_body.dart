import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/core/common/widgets/custom_elevated_button.dart';
import 'package:galaxy_emms_mobile/core/routes/app_route_path.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/models/page_item_model.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/widgets/dots_section.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/widgets/page_item.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/widgets/skip_button.dart';
import 'package:galaxy_emms_mobile/generated/l10n.dart';
import 'package:go_router/go_router.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() => _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState extends State<OnBoardingViewBody> {
  final PageController _pageController = PageController();

  int _currentPage = 0;

  bool get isLastPage => _currentPage == pageItems.length - 1;

  void nextPage() {
    if (isLastPage) {
      context.goNamed(AppRoutePath.login.name);
      return;
    }

    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
    );
  }

  void skipOnBoarding() {
    _pageController.animateToPage(
      pageItems.length - 1,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: 16.0,
          ),
          child: Column(
            children: [
              SkipButton(isLastPage: isLastPage),

              const SizedBox(height: 8),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  itemCount: pageItems.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    return PageItem(
                      pageItem: pageItems[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              DotsSection(
                currentPage: _currentPage,
              ),

              const SizedBox(height: 28),

              CustomElevatedButton(
                isExpanded: true,
                text: isLastPage
                    ? S.of(context).getStarted
                    : S.of(context).next,
                onPressed: nextPage,
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
