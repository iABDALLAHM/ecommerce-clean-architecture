import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class PaymentOption extends StatelessWidget {
  const PaymentOption({
    super.key,
    required this.paymentMethod,
    required this.isSelected,
    required this.onTap,
    required this.isImage,
  });
  final String paymentMethod;
  final bool isSelected;
  final bool isImage;
  final Function() onTap;
  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        padding: EdgeInsets.symmetric(horizontal: 2, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant,
          ),
        ),
        width: 70,
        height: 50,
        child: Center(
          child: isImage
              ? Image.asset(paymentMethod)
              : Text(
                  paymentMethod,
                  style: AppStyles.textStyle16Bold.copyWith(
                    color: context.colorScheme.onSurface,
                  ),
                ),
        ),
      ),
    );
  }
}
