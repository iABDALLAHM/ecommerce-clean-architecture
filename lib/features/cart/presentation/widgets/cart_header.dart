import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartHeader extends StatelessWidget {
  const CartHeader({super.key});

  @override
  Widget build(BuildContext context) {
    var cartItemsLenght = context.watch<CartCubit>().cartEntity.items.length;
    return Container(
      color: context.colors.primaryContainerLight,
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: cartItemsLenght == 0
            ? Text(
                LocaleKeys.home_cartHeaderTagWhenYouDontHaveProducts.tr(
                  context: context,
                ),
                style: AppStyles.textStyle13Regular.copyWith(
                  color: context.colorScheme.onPrimaryContainer,
                ),
              )
            : Text(
                LocaleKeys.home_cartHeaderTagWhenYouHaveProducts.tr(
                  context: context,
                ),
                style: AppStyles.textStyle13Regular.copyWith(
                  color: context.colorScheme.onPrimaryContainer,
                ),
              ),
      ),
    );
  }
}
