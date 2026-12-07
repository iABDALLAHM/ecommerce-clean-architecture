import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/constants.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_routes.dart';
import 'package:ecommerce_clean_architecture/features/main/domain/entities/product_entity/product_entity.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/cart/presentation/cubits/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_clean_architecture/features/main/presentation/home/widgets/mark_as_favorite_product_widget.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CustomFruitItem extends StatelessWidget {
  const CustomFruitItem({super.key, required this.productEntity});
  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    var currentLanguage = context.locale.languageCode;

    String? productName = currentLanguage == arabicLanguageCode
        ? productEntity.productName[productArabicName]
        : productEntity.productName[productEnglishName] ?? "";

    return GestureDetector(
      onTap: () {
        Map<String, dynamic> data = {
          "CartCubit": context.read<CartCubit>(),
          "ProductEntity": productEntity,
        };
        context.push(AppRoutes.itemDetails, extra: data);
      },
      child: Container(
        padding: EdgeInsetsDirectional.only(
          start: 8,
          end: 8,
          top: 8,
          bottom: 19,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: context.colorScheme.surfaceContainerLowest,
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CachedNetworkImage(
                imageUrl: productEntity.productImageUrl,
                alignment: Alignment.center,
                errorWidget: (context, url, error) {
                  return const Icon(Icons.broken_image);
                },
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MarkAsFavoriteProductWidget(productEntity: productEntity),
                Spacer(),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          productName ?? "",
                          style: AppStyles.textStyle13SemiBold,
                        ),
                        const SizedBox(height: 4),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    "${productEntity.productPrice} ${LocaleKeys.home_egyptianPound.tr(context: context)}",
                                style: AppStyles.textStyle13Bold.copyWith(
                                  color: context.colorScheme.secondary,
                                ),
                              ),
                              TextSpan(
                                text:
                                    " / ${LocaleKeys.home_amount.tr(context: context)}",
                                style: AppStyles.textStyle13Bold.copyWith(
                                  color: context.colorScheme.secondaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        context.read<CartCubit>().addProduct(
                          productEntity: productEntity,
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: ShapeDecoration(
                          color: context.colorScheme.primary,
                          shape: OvalBorder(),
                        ),
                        child: Icon(
                          Icons.add,
                          color: context.colorScheme.onPrimary,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
