import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:insta_soft_app/core/shared_widgets/custom_text_field_widget.dart';
import 'package:insta_soft_app/core/theme/sizes/app_radius.dart';
import 'package:insta_soft_app/core/utilities/app_colors.dart';
import 'package:insta_soft_app/core/utilities/app_strings.dart';

class SupplierBalancesSearchFieldWidget extends StatelessWidget {
  const SupplierBalancesSearchFieldWidget({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  static const int maxQueryLength = 100;

  @override
  Widget build(BuildContext context) {
    final hasText = controller.text.isNotEmpty;

    return CustomTextFieldWidget(
      controller: controller,
      hintText: AppStrings.searchSuppliersHint,
      prefixIcon: Icons.search_rounded,
      prefixColor: AppColors.primary,
      suffixIcon: hasText ? Icons.close_rounded : null,
      suffixOnPressed: hasText
          ? () {
              controller.clear();
              onClear();
            }
          : null,
      borderRadius: AppRadius.md,
      fillColor: AppColors.white,
      textInputAction: TextInputAction.search,
      inputFormatters: [LengthLimitingTextInputFormatter(maxQueryLength)],
      onChanged: onChanged,
    );
  }
}
