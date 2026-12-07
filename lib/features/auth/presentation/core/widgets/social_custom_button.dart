import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SocialCustomButton extends StatelessWidget {
  const SocialCustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.icon,
  });
  final Function() onPressed;
  final String text, icon;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        child: Row(
          children: [
            SvgPicture.asset(icon),
            Spacer(),
            Spacer(),
            Text(
              text,
              style: AppStyles.textStyle16SemiBold.copyWith(
                color: context.colorScheme.onSurface,
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
