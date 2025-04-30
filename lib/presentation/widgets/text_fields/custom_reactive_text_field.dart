import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reactive_forms/reactive_forms.dart';

class CustomReactiveTextField extends StatefulWidget {
  const CustomReactiveTextField({
    required this.formControl,
    this.obscureText = false,
    this.autofocus = false,
    this.focusNode,
    this.hintText,
    this.controller,
    this.prefix,
    this.suffix,
    this.validationMessages,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    super.key,
  });

  final FormControl formControl;
  final bool obscureText;
  final bool autofocus;
  final String? hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Widget? prefix;
  final Widget? suffix;
  final Map<String, ValidationMessageFunction>? validationMessages;

  final int? maxLines;
  final int? minLines;
  final int? maxLength;

  @override
  State<CustomReactiveTextField> createState() => _CustomReactiveTextFieldState();
}

class _CustomReactiveTextFieldState extends State<CustomReactiveTextField> {
  late final FocusNode _focusNode;

  Color _getBackgroundColor(BuildContext context) {
    if (_focusNode.hasFocus) {
      return context.colors.mainTone500;
    }

    return context.colors.mainTone400;
  }

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();

    _focusNode.addListener(() {
      setState(() {});
    });
  }

  InputDecoration _getInputDecoration(BuildContext context) {
    return InputDecoration(
      border: OutlineInputBorder(
        borderSide: BorderSide.none,
        borderRadius: BorderRadius.circular(24.r),
      ),
      fillColor: _getBackgroundColor(context),
      filled: true,
      hintText: widget.hintText,
      hintStyle: context.textStyles.bodyBoldS.copyWith(
        color: context.colors.mainTone700,
      ),
      errorStyle: context.textStyles.bodyBoldS.copyWith(
        color: context.colors.systemError,
      ),
      prefixIcon: widget.prefix,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 24.w,
        vertical: 18.h,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveTextField(
      maxLength: widget.maxLength,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      obscureText: widget.obscureText,
      formControl: widget.formControl,
      focusNode: _focusNode,
      controller: widget.controller,
      style: context.textStyles.bodyBoldS,
      cursorHeight: 14.r,
      cursorWidth: 1.5.r,
      cursorColor: context.colors.primaryContent,
      decoration: _getInputDecoration(context),
      autofocus: widget.autofocus,
      validationMessages: widget.validationMessages,
    );
  }
}
