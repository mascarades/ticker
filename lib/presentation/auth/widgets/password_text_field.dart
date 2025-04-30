import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/presentation/widgets/text_fields/custom_reactive_text_field.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:reactive_forms/reactive_forms.dart';

class PasswordTextField extends StatelessWidget {
  const PasswordTextField({
    required FormControl<String> formControl,
    Map<String, ValidationMessageFunction>? validationMessages,
    FocusNode? focusNode,
    this.hintText,
    this.autofocus = false,
    super.key,
  })  : _formControl = formControl,
        _validationMessages = validationMessages,
        _focusNode = focusNode;

  final FormControl<String> _formControl;
  final Map<String, ValidationMessageFunction>? _validationMessages;
  final FocusNode? _focusNode;
  final String? hintText;
  final bool autofocus;

  Widget _buildPrefix(BuildContext context) {
    return StreamBuilder(
      stream: _formControl.focusChanges,
      builder: (_, hasFocusSnap) {
        return ReactiveValueListenableBuilder<String>(
          formControl: _formControl,
          builder: (_, control, __) {
            Widget prefix;

            if (control.value?.isNotEmpty == true) {
              prefix = SvgPicture.asset(
                Svgs.lock,
              );
            } else {
              prefix = SvgPicture.asset(
                Svgs.lock,
                colorFilter: ColorFilter.mode(
                  context.colors.mainTone700,
                  BlendMode.srcIn,
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.only(
                top: 18.h,
                bottom: 18.h,
                left: 24.w,
                right: 8.w,
              ),
              child: prefix,
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomReactiveTextField(
      formControl: _formControl,
      prefix: _buildPrefix(context),
      hintText: hintText,
      validationMessages: _validationMessages,
      autofocus: autofocus,
      focusNode: _focusNode,
    );
  }
}
