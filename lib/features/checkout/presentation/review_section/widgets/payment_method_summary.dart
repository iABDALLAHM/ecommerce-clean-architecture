import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_colors.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/core/utils/assets.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/check_out_cubit/check_out_cubit.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentMethodSummary extends StatelessWidget {
  const PaymentMethodSummary({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = context
        .watch<CheckOutCubit>()
        .orderEntity
        .paymentDetailsEntity
        .provider;
    var colorScheme = Theme.of(context).colorScheme;
    var languageCode = context.locale.languageCode;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 9),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: colorScheme.surfaceContainerLowest,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                LocaleKeys.checkout_paymentMethod.tr(context: context),
                style: AppStyles.textStyle13Bold,
              ),
              Spacer(),
              Icon(Icons.edit_outlined, color: colorScheme.outline),
              const SizedBox(width: 6),
              Text(
                LocaleKeys.checkout_paymentMethodEditButton.tr(
                  context: context,
                ),
                style: AppStyles.textStyle13SemiBold.copyWith(
                  color: context.colors.textHint,
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          // Row(
          //   children: [
          //     Spacer(),
          //     Text(
          //       "**** **** **** ${cardEntity.cardNumber!.split("")[0]}${cardEntity.cardNumber!.split("")[1]}${cardEntity.cardNumber!.split("")[2]}${cardEntity.cardNumber!.split("")[3]}",
          //     ),
          //     const SizedBox(width: 30),
          //     Image.network(
          //       errorBuilder: (context, error, stackTrace) {
          //         return Icon(Icons.wallet);
          //       },
          //       kMasterCardIcon,
          //       width: 53,
          //       height: 34,
          //     ),
          //   ],
          // ),
          Row(
            children: [
              Spacer(),
              provider == PaymentProvider.none
                  ? Text(
                      languageCode == arabicLanguageCode ? "الدفع كاش" : "Cash",
                      style: AppStyles.textStyle13Regular.copyWith(
                        color: colorScheme.outline,
                      ),
                    )
                  : Image.asset(
                      Assets.stripePaymentMethod,
                      width: 50,
                      height: 50,
                    ),
              // Text(
              //   "PayedWith: $paymentMethod",
              //   style: AppStyles.textStyle16Regular,
              // ),
              const SizedBox(width: 30),
              Image.network(
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.wallet);
                },
                kMasterCardIcon,
                width: 53,
                height: 34,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String generateImage(String? paymentMethod) {
    if (paymentMethod == "Stripe") {
      return Assets.stripePaymentMethod;
    }
    return "";
  }
}
