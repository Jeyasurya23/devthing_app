import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/features/startup/widgets/onboarding_page_1.dart';
import 'package:devthing/features/startup/widgets/onboarding_page_2.dart';
import 'package:devthing/features/startup/widgets/onboarding_page_3.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onFinished;

  const OnboardingScreen({
    super.key,
    required this.onFinished,
  });

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends State<OnboardingScreen> {
  final PageController _controller =
      PageController();

  int currentPage = 0;

  final pages = const [
    OnboardingPage1(),
    OnboardingPage2(),
    OnboardingPage3(),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleButtonPress() async {
    if (currentPage < pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(
          milliseconds: 300,
        ),
        curve: Curves.easeInOut,
      );
    } else {

      widget.onFinished();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (_, index) {
                  return pages[index];
                },
              ),
            ),

            _buildBottomArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomArea() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: List.generate(
              pages.length,
              (index) => AnimatedContainer(
                duration: const Duration(
                  milliseconds: 300,
                ),
                margin:
                    const EdgeInsets.symmetric(
                  horizontal: 4,
                ),
                width:
                    currentPage == index
                        ? 24
                        : 8,
                height: 8,
                decoration: BoxDecoration(
                  color:
                      currentPage == index
                          ? context
                              .colors
                              .accent
                          : context
                              .colors
                              .text3,
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: AppButton(
              text:
                  currentPage ==
                          pages.length - 1
                      ? AppStrings
                          .onboarding_1ButtonText2
                      : AppStrings
                          .onboarding_1ButtonText,
              onPressed:
                  _handleButtonPress,
            ),
          ),
        ],
      ),
    );
  }
}