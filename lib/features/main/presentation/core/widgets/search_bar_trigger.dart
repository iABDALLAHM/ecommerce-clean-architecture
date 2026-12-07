import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_routes.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/core/utils/assets.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class SearchBarTrigger extends StatelessWidget {
  const SearchBarTrigger({super.key, required this.fromRoute});
  final String fromRoute;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextField(
        onTap: () {
          context.go("$fromRoute${AppRoutes.search}");
        },
        readOnly: true,
        decoration: InputDecoration(
          fillColor: context.colorScheme.surfaceContainer,
          filled: true,
          contentPadding: EdgeInsets.zero,
          focusedBorder: buildOutlineInputBorder(
            color: context.colorScheme.surface,
          ),

          enabledBorder: buildOutlineInputBorder(
            color: context.colorScheme.surface,
          ),

          border: buildOutlineInputBorder(color: context.colorScheme.surface),

          hintText: LocaleKeys.home_searchingTextField.tr(context: context),
          hintStyle: AppStyles.textStyle13Regular.copyWith(
            color: context.colors.textHint,
          ),

          prefixIcon: SvgPicture.asset(
            fit: BoxFit.scaleDown,
            Assets.imagesSearchIconSvg,
          ),

          suffixIcon: SvgPicture.asset(
            Assets.imagesFilterSearchIcon,
            fit: BoxFit.scaleDown,
          ),
        ),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder({required Color color}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: BorderSide(color: color),
      );
}
