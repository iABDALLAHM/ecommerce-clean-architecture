import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_colors.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/core/cubits/check_out_cubit/check_out_cubit.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddressSummary extends StatelessWidget {
  const AddressSummary({super.key});

  @override
  Widget build(BuildContext context) {
    var shippingAddressEntity = context
        .read<CheckOutCubit>()
        .orderEntity
        .shippingAddressEntity;
    var colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 2),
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
                LocaleKeys.checkout_shippingAddress.tr(context: context),
                style: AppStyles.textStyle13Bold,
              ),
              Spacer(),
              Icon(Icons.edit_outlined, color: colorScheme.outline),
              const SizedBox(width: 6),
              Text(
                LocaleKeys.checkout_shippingAddressEditButton.tr(
                  context: context,
                ),
                style: AppStyles.textStyle13SemiBold.copyWith(
                  color: context.colors.textHint,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on_outlined),
              Expanded(
                child: Text(
                  maxLines: 2,
                  "${LocaleKeys.checkout_messages_city.tr(context: context)} ${shippingAddressEntity.city}, ${LocaleKeys.checkout_messages_address.tr(context: context)} ${shippingAddressEntity.address}, ${LocaleKeys.checkout_messages_floorNumber.tr(context: context)} ${shippingAddressEntity.addressDetails}",
                  style: AppStyles.textStyle16Regular.copyWith(
                    color: colorScheme.outline,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
