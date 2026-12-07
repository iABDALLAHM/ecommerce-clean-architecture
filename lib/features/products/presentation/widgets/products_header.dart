import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/core/utils/assets.dart';
import 'package:ecommerce_clean_architecture/features/main/main.dart';
import 'package:ecommerce_clean_architecture/features/main/presentation/home/cubits/products_cubit/products_states.dart';
import 'package:ecommerce_clean_architecture/features/products/presentation/widgets/filter_bottom_sheet.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ProductsHeader extends StatelessWidget {
  const ProductsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BlocBuilder<ProductsCubit, ProductsStates>(
          builder: (context, state) {
            if (state is SuccessProductsState) {
              return Text(
                "${state.products.length} ${LocaleKeys.home_results.tr(context: context)}",
                style: AppStyles.textStyle16Bold.copyWith(
                  color: context.colorScheme.onSurface,
                ),
              );
            } else if (state is LoadingProductsState) {
              return Text(
                LocaleKeys.products_loadingProductsState.tr(context: context),
                style: AppStyles.textStyle16Bold,
              );
            }
            return Text(
              LocaleKeys.products_nothingProductsState.tr(context: context),
              style: AppStyles.textStyle16Bold,
            );
          },
        ),
        GestureDetector(
          onTap: () {
            showModalBottomSheet(
              isScrollControlled: true,
              useRootNavigator: true,
              context: context,
              builder: (_) => BlocProvider.value(
                value: context.read<ProductsCubit>(),
                child: FilterBottomSheet(),
              ),
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(width: 1, color: colorScheme.outlineVariant),
            ),
            child: SvgPicture.asset(Assets.imagesArrowSwapHorizontal),
          ),
        ),
      ],
    );
  }
}
