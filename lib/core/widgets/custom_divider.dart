import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(color: context.colors.dividerColor);
  }
}
