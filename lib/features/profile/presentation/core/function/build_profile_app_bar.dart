import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

AppBar buildProfileAppBar(
  BuildContext context, {
  required String title,
  bool isMain = false,
}) {
  var colorScheme = Theme.of(context).colorScheme;
  var appBarTheme = Theme.of(context).appBarTheme;

  return AppBar(
    title: Text(
      title,
      style: AppStyles.textStyle19Bold.copyWith(color: colorScheme.onSurface),
    ),
    centerTitle: true,
    leading: CircleAvatar(
      backgroundColor: appBarTheme.backgroundColor,
      radius: 21,
      child: GestureDetector(
        onTap: () {
          if (!isMain) {
            context.pop();
          }
        },
        child: Icon(
          Icons.arrow_back_ios_new,
          size: 20,
          color: colorScheme.onSurface,
        ),
      ),
    ),
  );
}
