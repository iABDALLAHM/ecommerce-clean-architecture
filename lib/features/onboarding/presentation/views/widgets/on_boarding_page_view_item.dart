import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_colors.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_routes.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/onboarding/presentation/cubits/onboarding_cubit/onboarding_cubit.dart';
import 'package:ecommerce_clean_architecture/features/onboarding/presentation/cubits/onboarding_cubit/onboarding_state.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class OnBoardingPageViewItem extends StatelessWidget {
  const OnBoardingPageViewItem({
    super.key,
    required this.backgroundImage,
    required this.onBoardingLogo,
    required this.widget,
    required this.subTitle,
    required this.isSecond,
  });
  final String backgroundImage, onBoardingLogo, subTitle;
  final Widget widget;
  final bool isSecond;
  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var height = MediaQuery.sizeOf(context).height;
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox(
              width: double.infinity,
              child: SvgPicture.asset(backgroundImage, fit: BoxFit.fill),
            ),
            Positioned(
              right: 0,
              top: height * 0.23,
              left: 0,
              child: SvgPicture.asset(onBoardingLogo, fit: BoxFit.scaleDown),
            ),
            isSecond == false
                ? SizedBox()
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 45,
                      horizontal: 30,
                    ),
                    child: BlocListener<OnboardingCubit, OnboardingState>(
                      listener: (context, state) {
                        if (state is SuccessSkipOnBoardingState) {
                          context.go(AppRoutes.login);
                        }
                      },
                      child: GestureDetector(
                        onTap: () {
                          context
                              .read<OnboardingCubit>()
                              .handleSkipOnboarding();
                        },
                        child: Text(
                          LocaleKeys.onboarding_skipNow.tr(context: context),
                          style: AppStyles.textStyle13Regular.copyWith(
                            color: AppColors.light.textHint,
                          ),
                        ),
                      ),
                    ),
                  ),
          ],
        ),
        SizedBox(height: height * 0.15),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
          child: widget,
        ),
        const SizedBox(height: 24),
        Text(
          subTitle,
          style: AppStyles.textStyle13SemiBold.copyWith(
            color: colorScheme.outline,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
