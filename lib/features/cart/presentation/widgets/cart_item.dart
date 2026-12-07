import 'dart:developer';
import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/functions/show_snack_bar.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/features/cart/domain/entities/cart_item_entity/cart_item_entity.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/cubits/cart_cubit/cart_states.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/widgets/cart_item_action_buttons.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/widgets/custom_item_image.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartItem extends StatelessWidget {
  const CartItem({super.key, required this.cartItemEntity});

  final CartItemEntity cartItemEntity;

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    var currentLanguage = context.locale.languageCode;

    String? productName = currentLanguage == arabicLanguageCode
        ? cartItemEntity.productEntity.productName[productArabicName]
        : cartItemEntity.productEntity.productName[productEnglishName] ?? "";

    return BlocListener<CartCubit, CartStates>(
      listenWhen: (previous, current) {
        if (current is CartUpdatedState) {
          return current.cartItemEntity == cartItemEntity;
        } else if (current is CartUpdatedState) {
          return current.cartItemEntity == cartItemEntity;
        }
        return false;
      },
      listener: (context, state) {
        log("widget build");
        if (state is CartUpdatedState) {
          showSnackBar(
            context,
            message: LocaleKeys.cart_messages_cartItemIncremented.tr(
              namedArgs: {'itemName': productName ?? ''},
              context: context,
            ),
          );
        } else if (state is CartUpdatedState) {
          showSnackBar(
            context,
            message: LocaleKeys.cart_messages_cartItemDecremented.tr(
              namedArgs: {'itemName': productName ?? ''},
              context: context,
            ),
          );
        }
      },
      child: IntrinsicHeight(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomItemImage(
                imageUrl: cartItemEntity.productEntity.productImageUrl,
              ),
              const SizedBox(width: 17),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName ?? "",
                    style: AppStyles.textStyle13Bold.copyWith(
                      color: context.colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${cartItemEntity.quantity} ${LocaleKeys.cart_cartAmount.tr(context: context)}",
                    style: AppStyles.textStyle13Regular.copyWith(
                      color: colorScheme.secondaryContainer,
                    ),
                  ),
                  const SizedBox(height: 12),
                  CartItemActionButtons(cartItemEntity: cartItemEntity),
                ],
              ),
              Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      context.read<CartCubit>().deleteCartItem(
                        cartItemEntity: cartItemEntity,
                      );
                    },
                    child: Icon(
                      Icons.delete_outline,
                      color: context.colors.textHint,
                    ),
                  ),
                  Text(
                    "${cartItemEntity.calculateTotalPrice()} ${LocaleKeys.cart_cartCurrency.tr(context: context)}",
                    style: AppStyles.textStyle16Bold.copyWith(
                      color: colorScheme.secondaryContainer,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
