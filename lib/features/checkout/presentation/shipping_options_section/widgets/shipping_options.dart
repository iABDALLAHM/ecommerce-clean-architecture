import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/check_out_cubit/check_out_cubit.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/shipping_options_section/widgets/shipping_item.dart';
import 'package:ecommerce_clean_architecture/features/profile/domain/entities/card_entity/payment_details_entity.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShippingOptions extends StatelessWidget {
  const ShippingOptions({super.key});

  @override
  Widget build(BuildContext context) {
    var checkOutCubit = context.read<CheckOutCubit>();

    var totalPrice = context
        .read<CheckOutCubit>()
        .orderEntity
        .cartEntity
        .calculateTotalPrice()
        .round()
        .toInt();

    var orderEntity = context.watch<CheckOutCubit>().orderEntity;

    return Column(
      children: [
        ShippingItem(
          onPressed: () {
            checkOutCubit.updateShippingOptions(provider: PaymentProvider.none);
          },
          isSelected:
              orderEntity.paymentDetailsEntity.provider == PaymentProvider.none,
          title: LocaleKeys.checkout_cashOnDelivery.tr(context: context),
          subTitle: LocaleKeys.checkout_deliveryFromLocation.tr(
            context: context,
          ),
          price: totalPrice + 40,
        ),
        const SizedBox(height: 8),
        ShippingItem(
          onPressed: () {
            checkOutCubit.updateShippingOptions(
              provider: PaymentProvider.stripe,
            );
          },
          isSelected:
              orderEntity.paymentDetailsEntity.provider ==
              PaymentProvider.stripe,
          title: LocaleKeys.checkout_buyNowPayLater.tr(context: context),
          subTitle: LocaleKeys.checkout_yourPaymentMethod.tr(context: context),
        ),
      ],
    );
  }
}
