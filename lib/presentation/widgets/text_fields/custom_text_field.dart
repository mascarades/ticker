import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    this.autofocus = false,
    this.focusNode,
    this.hintText,
    this.controller,
    this.prefix,
    this.suffix,
    super.key,
  });

  final bool autofocus;

  final String? hintText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Widget? prefix;
  final Widget? suffix;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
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
        borderRadius: BorderRadius.circular(100.r),
      ),
      fillColor: _getBackgroundColor(context),
      filled: true,
      hintText: widget.hintText,
      hintStyle: context.textStyles.bodyBoldS.copyWith(
        color: context.colors.mainTone700,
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
    return TextField(
      focusNode: _focusNode,
      controller: widget.controller,
      style: context.textStyles.bodyBoldS,
      cursorHeight: 14.r,
      cursorWidth: 1.5.r,
      cursorColor: context.colors.primaryContent,
      decoration: _getInputDecoration(context),
      autofocus: widget.autofocus,
    );
  }
}
