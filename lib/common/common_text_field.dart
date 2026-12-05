import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CommonTextFormField extends StatelessWidget {
  final String? title;
  final String hint;
  final TextStyle? titleTextStyle;
  final TextInputFormatter? filteringTextInputFormatter;
  final bool? readOnly;
  final Color? fillColor;
  final int? maxline;
  final IconData? icons;
  final String? prefixText;
  final TextInputType type;
  final BoxShadow? shadow;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  const CommonTextFormField({
    super.key,
    this.shadow,
    this.fillColor,
    this.filteringTextInputFormatter,
    this.readOnly,
    this.titleTextStyle,
    this.icons,
    this.prefixText,
    this.title,
    this.validator,
    required this.hint,
    required this.type,
    required this.controller,
    this.onChanged,
    this.maxline,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title?.isNotEmpty ?? false)
          Text(title!, style: titleTextStyle ?? textTheme.bodyMedium),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            boxShadow: [?shadow],
          ),
          child: TextFormField(
            style: textTheme.bodySmall,
            readOnly: readOnly ?? false,
            autovalidateMode: AutovalidateMode.always,
            keyboardType: type,
            maxLines: maxline ?? 1,
            controller: controller,
            inputFormatters: [?filteringTextInputFormatter],
            onChanged: onChanged,
            decoration: InputDecoration(
              prefixIcon: icons != null
                  ? Icon(icons, color: colorScheme.primary)
                  : null,
              prefixText: prefixText,
              prefixStyle: textTheme.bodySmall,
              filled: true,
              fillColor: fillColor ?? Theme.of(context).cardColor,
              focusColor: Theme.of(context).cardColor,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12.0,
                horizontal: 10.0,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(width: 1.5, color: colorScheme.primary),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
                borderSide: BorderSide(width: 1.5, color: colorScheme.primary),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(width: 1.5, color: colorScheme.error),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide(width: 1.5, color: colorScheme.error),
              ),
              errorStyle: textTheme.labelLarge?.copyWith(
                color: colorScheme.error,
              ),
              hintText: hint,
              hintStyle: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            validator: validator,
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
