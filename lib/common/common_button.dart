import 'package:flutter/material.dart';

class CommonButton extends StatelessWidget {
  const CommonButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.haveRequirement,
    this.isLoading = false,
    this.isSelected = false,
    this.elevation,
    this.requirementComplete,
    this.width,
    this.height,
    this.style,
    this.borderRadius,
    this.backgroundColor,
    this.gradient,
    this.fontWeight,
    this.fontSize,
    this.textColor,
    this.padding,
    this.borderColor,
    this.borderWidth,
    this.widget,
  });

  final double? elevation;
  final bool haveRequirement;
  final bool? requirementComplete;

  final String text;
  final double? width;
  final double? height;
  final double? fontSize;

  final VoidCallback? onPressed;

  final TextStyle? style;
  final double? borderRadius;

  final Color? backgroundColor;
  final Gradient? gradient;

  final Color? textColor;
  final FontWeight? fontWeight;

  final EdgeInsets? padding;

  final Color? borderColor;
  final double? borderWidth;

  final Widget? widget;

  final bool isLoading;

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final bool isRequirementComplete =
        !haveRequirement || requirementComplete == true;

    final VoidCallback? buttonAction = isLoading
        ? null
        : isRequirementComplete
        ? onPressed
        : null;

    final Color buttonColor = isSelected
        ? colorScheme.primary
        : Colors.transparent;

    final Color buttonTextColor = isSelected
        ? colorScheme.onPrimary
        : colorScheme.onSurface;

    return SizedBox(
      width: width,
      height: height,
      child: Container(
        decoration: BoxDecoration(
          gradient: gradient,
          color: gradient == null
              ? buttonColor
              : null,
          borderRadius: BorderRadius.circular(
            borderRadius ?? 10,
          ),
        ),
        child: ElevatedButton(
          onPressed: buttonAction,
          style: ElevatedButton.styleFrom(
            elevation: elevation ?? 1,

            backgroundColor: Colors.transparent,

            shadowColor: Colors.transparent,

            foregroundColor:
            textColor ?? buttonTextColor,

            padding: padding ??
                const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                borderRadius ?? 10,
              ),
              side: BorderSide(
                color: borderColor ?? Colors.transparent,
                width: borderWidth ?? 0,
              ),
            ),
          ),
          child: isLoading
              ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              color: colorScheme.onPrimary,
              strokeWidth: 3,
            ),
          )
              : widget ??
              Text(
                text,
                style: style ??
                    textTheme.bodyMedium?.copyWith(
                      color: textColor ??
                          buttonTextColor,
                      fontWeight:
                      fontWeight ??
                          FontWeight.w600,
                      fontSize: fontSize,
                    ),
              ),
        ),
      ),
    );
  }
}