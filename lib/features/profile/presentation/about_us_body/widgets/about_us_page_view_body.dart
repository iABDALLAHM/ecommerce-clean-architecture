import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';

class AboutUsPageViewBody extends StatelessWidget {
  const AboutUsPageViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kHorizontalPadding),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: colorScheme.surfaceContainerLowest,
              ),
              child: Column(
                children: [
                  Text(
                    textAlign: TextAlign.start,
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: context.colors.textHint,
                    ),
                    LocaleKeys.profile_aboutUs_intro.tr(context: context),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    textAlign: TextAlign.start,
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: colorScheme.onSurface,
                    ),
                    LocaleKeys.profile_aboutUs_selection.tr(context: context),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    textAlign: TextAlign.start,
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: context.colors.textHint,
                    ),
                    LocaleKeys.profile_aboutUs_quality.tr(context: context),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    textAlign: TextAlign.start,
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: colorScheme.onSurface,
                    ),
                    LocaleKeys.profile_aboutUs_experience.tr(context: context),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    textAlign: TextAlign.start,
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: colorScheme.onSurface,
                    ),
                    LocaleKeys.profile_aboutUs_commitment.tr(context: context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
