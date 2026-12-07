import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/utils/assets.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/onboarding/presentation/views/widgets/on_boarding_page_view_item.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';

class OnBoardingPageView extends StatefulWidget {
  const OnBoardingPageView({
    super.key,
    required this.pageController,
    required this.onPageChanged,
  });
  final PageController pageController;
  final Function(int) onPageChanged;

  @override
  State<OnBoardingPageView> createState() => _OnBoardingPageViewState();
}

class _OnBoardingPageViewState extends State<OnBoardingPageView> {
  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;

    return PageView(
      onPageChanged: (value) {
        log("currentOnBoardingPage $value");
        setState(() {
          widget.onPageChanged(value);
        });
      },
      controller: widget.pageController,
      children: [
        OnBoardingPageViewItem(
          isSecond: true,
          backgroundImage: Assets.imagesFirstSplashViewBackground,
          onBoardingLogo: Assets.imagesFirstSplashViewLogo,
          widget: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: LocaleKeys.onboarding_hello.tr(context: context),
                  style: AppStyles.textStyle23Bold.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
                TextSpan(
                  text: "Fruit",
                  style: AppStyles.textStyle23Bold.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                TextSpan(
                  text: "HUB",
                  style: AppStyles.textStyle23Bold.copyWith(
                    color: colorScheme.secondary,
                  ),
                ),
              ],
            ),
          ),
          subTitle: LocaleKeys.onboarding_description1.tr(context: context),
        ),
        OnBoardingPageViewItem(
          isSecond: false,
          backgroundImage: Assets.imagesSecondSplashViewBackground,
          onBoardingLogo: Assets.imagesSecondSplashViewLogo,
          widget: Text(
            LocaleKeys.onboarding_shopping.tr(context: context),
            style: AppStyles.textStyle23Bold.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          subTitle: LocaleKeys.onboarding_description2.tr(context: context),
        ),
      ],
    );
  }
}
