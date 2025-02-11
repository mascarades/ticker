import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:custom_library/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EmailTextField extends StatefulWidget {
  const EmailTextField({
    required TextEditingController controller,
    FocusNode? focusNode,
    super.key,
  })  : _controller = controller,
        _focusNode = focusNode;

  final TextEditingController _controller;
  final FocusNode? _focusNode;

  @override
  State<EmailTextField> createState() => _EmailTextFieldState();
}

class _EmailTextFieldState extends State<EmailTextField> {
  late final FocusNode _focusNode = widget._focusNode ?? FocusNode();

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(_focusListener);
    widget._controller.addListener(_textControllerListener);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    widget._controller.removeListener(_textControllerListener);

    super.dispose();
  }

  void _focusListener() {
    setState(() {});
  }

  void _textControllerListener() {
    setState(() {});
  }

  Widget _buildPrefix(BuildContext context) {
    Widget prefix;

    if (widget._controller.text.isNotEmpty) {
      prefix = SvgPicture.asset(
        Svgs.mail,
      );
    } else {
      prefix = SvgPicture.asset(
        Svgs.mail,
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
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      focusNode: _focusNode,
      prefix: _buildPrefix(context),
      hintText: 'Email',
      controller: widget._controller,
    );
  }
}
