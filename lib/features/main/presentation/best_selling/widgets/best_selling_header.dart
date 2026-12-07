import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';

class BestSellingHeader extends StatelessWidget {
  const BestSellingHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.home_bestSellerHomeHeader.tr(context: context),
          style: AppStyles.textStyle16Bold.copyWith(
            color: context.colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
