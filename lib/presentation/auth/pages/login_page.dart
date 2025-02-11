import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {},
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(
          Color(0xFFCE0F26),
        ),
        minimumSize: WidgetStatePropertyAll(
          Size.fromHeight(
            70.h,
          ),
        ),
      ),
      icon: SvgPicture.asset(
        Svgs.google,
        colorFilter: ColorFilter.mode(context.colors.primaryBg, BlendMode.srcIn),
      ),
    );
  }
}
