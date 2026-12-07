import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/functions/get_specific_date.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/checkout/checkout.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    var languageCode = context.locale.languageCode;

    var myOrderEntity = context.read<OrderEntity>();
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${LocaleKeys.profile_myOrdersPageOrdersNumber.tr(context: context)} ${myOrderEntity.orderNumber}",
          style: AppStyles.textStyle13Bold,
        ),
        Text(
          "${LocaleKeys.profile_myOrdersPageOrderdAt.tr(context: context)} ${getSpecificDate(date: myOrderEntity.date, context: context)}",
          style: AppStyles.textStyle11Regular.copyWith(
            color: context.colors.textHint,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: LocaleKeys.checkout_trackOrderPageNumberOfItems.tr(
                      context: context,
                    ),
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: context.colors.textHint,
                    ),
                  ),
                  TextSpan(
                    text: ": ${myOrderEntity.cartEntity.items.length} -",
                    style: AppStyles.textStyle13Bold,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            Text(
              "${myOrderEntity.totalPrice.round()} ${languageCode == arabicLanguageCode ? "جنية" : "EGP"}",
              style: AppStyles.textStyle13Bold,
            ),
          ],
        ),
      ],
    );
  }
}
