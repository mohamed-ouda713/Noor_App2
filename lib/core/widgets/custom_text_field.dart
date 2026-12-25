import 'package:material_ui/material_ui.dart';
import 'package:noor_app/theme/app_colors.dart';
import 'package:noor_app/theme/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      style: AppTextStyles.inspirationInput,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.fieldFillColor,
        hintText: 'أشعر بالقلق، أبحث عن الطمأنينة...',
        hintStyle: AppTextStyles.inspirationHint,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        // In RTL, prefixIcon renders on the right side of the field.
        prefixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(start: 18, end: 10),
          child: Icon(
            Icons.search_rounded,
            color: AppColors.iconColor,
            size: 26,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide(color: AppColors.borderColor, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide(color: AppColors.iconColor, width: 1.5),
        ),
      ),
    );
  }
}
