import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/features/checkout/presentation/review_order/views/widgets/review_order_view_body.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';

class ReviewOrderView extends StatelessWidget {
  const ReviewOrderView({super.key, required this.data});
  final Map<String, dynamic> data;
  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox(),
        title: Text(
          LocaleKeys.checkout_reviewPageAppBar.tr(context: context),
          style: AppStyles.textStyle19Bold.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: ReviewOrderViewBody(orderEntity: data["orderEntity"]),
    );
  }
}
