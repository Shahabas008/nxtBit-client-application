import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_color.dart';
import 'package:nxtbit_client_application/src/presentation/core/constants/app_typography.dart';
import 'package:nxtbit_client_application/src/presentation/core/widgets/gradient_outline_input_border_color.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

class PrimaryTextFormField extends StatefulWidget {
  const PrimaryTextFormField({
    super.key,
    this.contentPadding,
    this.controller,
    this.errorMessage,
    this.keyboardType,
    this.obscureText = false,
    this.textCapitalization,
    this.onTap,
    this.readOnly,
    this.maxLines,
    this.textInputAction,
    this.hint,
    this.autoFocus = false,
    this.enabled,
    this.maxLength,
    this.suffix,
    this.validator,
    this.onChanged,
    this.prefix,
    this.hintStyle,
    this.enableInteractiveSelection,
    this.inputFormatter,
    this.autovalidateMode,
    this.prefixIcon,
    this.counter,
    this.style,
    this.counterText,
    this.minLines,
    this.prefixIconConstraints,
    this.showCursor,
    this.cursorHeight,
    this.isCollapsed,
    this.isDense,
    this.cursorColor,
    this.initialValue,
    this.focusNode,
  });
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final Function? validator;
  final bool obscureText;
  final String? errorMessage;
  final TextCapitalization? textCapitalization;
  final bool? readOnly;
  final Function? onTap;
  final int? maxLines;
  final int? minLines;
  final bool? autoFocus;
  final String? hint;
  final TextInputAction? textInputAction;
  final bool? enabled;
  final int? maxLength;
  final Widget? suffix;
  final Widget? prefix;
  final Function(String)? onChanged;
  final TextStyle? hintStyle;
  final bool? enableInteractiveSelection;
  final AutovalidateMode? autovalidateMode;
  final List<TextInputFormatter>? inputFormatter;
  final Widget? prefixIcon;
  final Widget? counter;
  final TextStyle? style;
  final String? counterText;
  final double? prefixIconConstraints;
  final bool? showCursor;
  final double? cursorHeight;
  final bool? isDense;
  final bool? isCollapsed;
  final Color? cursorColor;
  final String? initialValue;
  final FocusNode? focusNode;
  @override
  State<PrimaryTextFormField> createState() => _PrimaryTextFormFieldState();
}

class _PrimaryTextFormFieldState extends State<PrimaryTextFormField> {
  @override
  Widget build(BuildContext context) {
    final kSize = MediaQuery.of(context).size;
    return TextFormField(
      focusNode: widget.focusNode,
      initialValue: widget.initialValue,
      inputFormatters: widget.inputFormatter,
      enableInteractiveSelection: widget.enableInteractiveSelection ?? true,
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      enableSuggestions: false,
      autocorrect: false,
      showCursor: widget.showCursor ?? true,
      autofocus: widget.autoFocus!,
      style:
          widget.style ??
          AppTypography.sfProMedium.copyWith(
            color: AppColors.whiteColor,
            fontSize: 18.sp,
          ),
      readOnly: widget.readOnly ?? false,
      enabled: widget.enabled ?? true,
      textInputAction: widget.textInputAction ?? TextInputAction.next,
      textCapitalization:
          widget.textCapitalization ?? TextCapitalization.sentences,
      autovalidateMode:
          widget.autovalidateMode ?? AutovalidateMode.onUserInteraction,
      onChanged: widget.onChanged,
      onTap: () {
        widget.onTap;
      },
      validator: (value) {
        if (widget.validator != null && !widget.validator!(value)) {
          return widget.errorMessage;
        }
        return null;
      },
      obscureText: widget.obscureText,
      controller: widget.controller,
      minLines: widget.minLines ?? 1,
      maxLines: widget.maxLines ?? 1,
      maxLength: widget.maxLength,
      obscuringCharacter: '*',
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        filled: true,
        contentPadding:
            widget.contentPadding ??
            EdgeInsets.symmetric(
              vertical: 20.dp,
              horizontal: kSize.width * .03,
            ),
        isDense: widget.isDense ?? false,
        isCollapsed: widget.isCollapsed ?? false,
        counter: widget.counter ?? const SizedBox(),
        counterText: widget.counterText,
        fillColor: Colors.transparent,
        suffixIcon: widget.suffix,
        suffixIconConstraints: BoxConstraints(minWidth: kSize.width * 0.15),
        disabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.strokeColor),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: GradientOutlineInputBorder(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(12),
        ),
        errorStyle: TextStyle(fontFamily: "SFProDisplay", fontSize: 12.sp),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.strokeColor2),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: AppColors.strokeColor2),
          borderRadius: BorderRadius.circular(12),
        ),
        hintText: widget.hint,
        hintStyle:
            widget.hintStyle ??
            AppTypography.sfProMedium.copyWith(
              color: AppColors.tertiaryColor2,
              fontSize: 16.sp,
            ),
        prefix: widget.prefix,
        prefixIconConstraints: BoxConstraints(
          minWidth: widget.prefixIconConstraints ?? kSize.width * .1,
        ),
        prefixIcon: widget.prefixIcon,
      ),
      cursorColor: AppColors.whiteColor,
      cursorWidth: kSize.height * 0.002,
    );
  }
}
