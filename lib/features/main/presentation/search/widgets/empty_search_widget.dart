import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/core/utils/assets.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EmptySearchWidget extends StatelessWidget {
  const EmptySearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            width: double.infinity,
            padding: EdgeInsets.only(bottom: 90, right: 20, top: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: colorScheme.onPrimary,
              boxShadow: [
                BoxShadow(
                  color: context.colorScheme.outlineVariant,
                  offset: Offset(0, 3),
                  spreadRadius: 0,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Text(
              LocaleKeys.search_noSearchResults.tr(context: context),
              style: AppStyles.textStyle13Regular.copyWith(
                color: context.colors.textHint,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 22),
            child: SvgPicture.asset(Assets.imagesSearchillstrationIcon),
          ),
          const SizedBox(height: 43),
          Text(
            LocaleKeys.search_search.tr(context: context),
            style: AppStyles.textStyle16Bold.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          Text(
            LocaleKeys.search_emptySearchResult.tr(context: context),
            style: AppStyles.textStyle13Regular.copyWith(
              color: context.colors.textHint,
            ),
          ),
        ],
      ),
    );
  }
}
