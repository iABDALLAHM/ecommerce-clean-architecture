import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce_clean_architecture/core/extensions/theme_extension.dart';
import 'package:ecommerce_clean_architecture/core/utils/app_styles.dart';
import 'package:ecommerce_clean_architecture/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';

class SaveLocationSection extends StatefulWidget {
  const SaveLocationSection({super.key, required this.isSaveLocation});
  final ValueChanged<bool> isSaveLocation;
  @override
  State<SaveLocationSection> createState() => _SaveLocationSectionState();
}

class _SaveLocationSectionState extends State<SaveLocationSection> {
  bool isActive = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Switch(
          value: isActive,
          onChanged: (value) {
            setState(() {
              isActive = value;
            });
            widget.isSaveLocation(isActive);
          },
        ),
        const SizedBox(width: 8),
        Text(
          LocaleKeys.checkout_saveAddressSwitch.tr(context: context),
          style: AppStyles.textStyle13SemiBold.copyWith(
            color: context.colors.textHint,
          ),
        ),
      ],
    );
  }
}
