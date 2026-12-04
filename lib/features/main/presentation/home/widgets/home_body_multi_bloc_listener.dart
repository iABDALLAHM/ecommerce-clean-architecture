import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/functions/show_snack_bar.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/cubits/cart_cubit/cart_states.dart';
import 'package:ecommerce_clean_architecture/features/main/presentation/home/cubits/add_favorite_product_cubit/add_favorite_product_cubit.dart';
import 'package:ecommerce_clean_architecture/features/main/presentation/home/cubits/add_favorite_product_cubit/favorite_product_states.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBodyMultiBlocListenr extends StatelessWidget {
  const HomeBodyMultiBlocListenr({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AddFavoriteProductCubit, FavoriteProductStates>(
          listener: (context, state) {
            if (state is SuccessAddFavoriteProduct) {
              showSnackBar(
                context,
                message: LocaleKeys.home_messages_addProductToFav.tr(
                  context: context,
                ),
              );
            } else if (state is SuccessRemoveFavoriteProduct) {
              showSnackBar(
                context,
                message: LocaleKeys.home_messages_removeProductFromFav.tr(
                  context: context,
                ),
              );
            } else if (state is FailureAddFavoriteProduct) {
              showSnackBar(context, message: state.errorMessage);
            } else if (state is FailureRemoveFavoriteProduct) {
              showSnackBar(context, message: state.errorMessage);
            }
          },
        ),

        BlocListener<CartCubit, CartStates>(
          listener: (context, state) {
            if (state is CartUpdatedState) {
              showSnackBar(
                context,
                message: LocaleKeys.home_messages_addProductToCart.tr(
                  context: context,
                ),
              );
            } else if (state is CartUpdatedState) {
              showSnackBar(
                context,
                message: LocaleKeys.home_messages_loadingAddProductToCart.tr(
                  context: context,
                ),
              );
            } else if (state is CartUpdatedState) {
              showSnackBar(
                context,
                message: LocaleKeys.home_messages_productIncrementedInCart.tr(
                  context: context,
                ),
              );
            } else if (state is CartUpdatedState) {
              showSnackBar(
                context,
                message: LocaleKeys.home_messages_productDecrementedFromCart.tr(
                  context: context,
                ),
              );
            }
          },
        ),
      ],
      child: child,
    );
  }
}
