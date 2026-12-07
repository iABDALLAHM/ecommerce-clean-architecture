import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.checkout_paymentMethod.tr(context: context),
            style: AppStyles.textStyle13Bold,
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              Spacer(),
              provider == PaymentProvider.none
                  ? Text(
                      languageCode == arabicLanguageCode
                          ? "الدفع كاش"
                          : "Cash (COD)",
                      style: AppStyles.textStyle13Regular.copyWith(
                        color: colorScheme.outline,
                      ),
                    )
                  : Image.asset(
                      Assets.stripePaymentMethod,
                      width: 50,
                      height: 50,
                    ),
              const SizedBox(width: 30),
              CachedNetworkImage(
                imageUrl: kMasterCardIcon,
                errorWidget: (context, url, error) {
                  return Icon(Icons.wallet);
                },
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
