import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/check_out_cubit/check_out_cubit.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderSummary extends StatelessWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context
        .watch<CheckOutCubit>()
        .orderEntity
        .paymentDetailsEntity
        .provider;
    var colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.checkout_orderSummarySection.tr(context: context),
          style: AppStyles.textStyle13Bold,
        ),
        const SizedBox(height: 8),
        Container(
          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: colorScheme.surfaceContainerLowest,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.checkout_orderSummarySectionSubtotal.tr(
                        context: context,
                      ),
                      style: AppStyles.textStyle13Regular.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),

                    Text(
                      "${context.read<CheckOutCubit>().orderEntity.cartEntity.calculateTotalPrice().round()} جنيه",
                      style: AppStyles.textStyle16SemiBold,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.checkout_orderSummarySectionDelivery.tr(
                      context: context,
                    ),
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: context.colorScheme.outline,
                    ),
                  ),
                  Text(
                    provider == PaymentProvider.none ? "40 جنية" : "0 جنية",
                    style: AppStyles.textStyle13SemiBold.copyWith(
                      color: colorScheme.outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Divider(endIndent: 34, indent: 34),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.checkout_orderSummarySectionTotal.tr(
                      context: context,
                    ),
                    style: AppStyles.textStyle16Bold,
                  ),
                  Text(
                    "${provider == PaymentProvider.none ? context.read<CheckOutCubit>().orderEntity.cartEntity.calculateTotalPrice().round() + 40 : context.read<CheckOutCubit>().orderEntity.cartEntity.calculateTotalPrice().round()} جنيه",
                    style: AppStyles.textStyle16Bold,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
