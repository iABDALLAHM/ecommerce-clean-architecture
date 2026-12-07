import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_routes.dart';
import 'package:ecommerce_clean_architecture/core/widgets/custom_button.dart';
import 'package:ecommerce_clean_architecture/features/onboarding/presentation/cubits/onboarding_cubit/onboarding_cubit.dart';
import 'package:ecommerce_clean_architecture/features/onboarding/presentation/cubits/onboarding_cubit/onboarding_state.dart';
import 'package:ecommerce_clean_architecture/features/onboarding/presentation/views/widgets/custom_indicator.dart';
import 'package:ecommerce_clean_architecture/features/onboarding/presentation/views/widgets/on_boarding_page_view.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OnboardingViewBody extends StatefulWidget {
  const OnboardingViewBody({super.key});

  @override
  State<OnboardingViewBody> createState() => _OnboardingViewBodyState();
}

class _OnboardingViewBodyState extends State<OnboardingViewBody> {
  late PageController pageController;
  int currentPage = 0;

  @override
  void initState() {
    pageController = PageController();
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: OnBoardingPageView(
            pageController: pageController,
            onPageChanged: (value) {
              setState(() {
                currentPage = value;
              });
            },
          ),
        ),
        CustomIndicator(currentPage: currentPage),
        const SizedBox(height: 29),
        currentPage == 1
            ? SizedBox(
                width: double.infinity,
                height: 54,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kHorizontalPadding,
                  ),
                  child: Visibility(
                    maintainAnimation: true,
                    maintainSize: true,
                    maintainState: true,
                    child: BlocListener<OnboardingCubit, OnboardingState>(
                      listener: (context, state) {
                        if (state is SuccessSkipOnBoardingState) {
                          context.go(AppRoutes.login);
                        }
                      },
                      child: CustomButton(
                        text: LocaleKeys.onboarding_startNow.tr(
                          context: context,
                        ),
                        onPressed: () {
                          context
                              .read<OnboardingCubit>()
                              .handleSkipOnboarding();
                        },
                      ),
                    ),
                  ),
                ),
              )
            : SizedBox(width: double.infinity, height: 54),
        const SizedBox(height: 43),
      ],
    );
  }
}
