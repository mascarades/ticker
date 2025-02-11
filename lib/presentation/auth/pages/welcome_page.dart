import 'package:custom_library/presentation/auth/widgets/auth_app_bar.dart';
import 'package:custom_library/presentation/auth/widgets/email_text_field.dart';
import 'package:custom_library/presentation/widgets/buttons/custom_cta_button.dart';
import 'package:custom_library/presentation/widgets/buttons/custom_stroke_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final TextEditingController _emailController = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(Duration(milliseconds: 300));
      if (mounted) {
        _emailFocusNode.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AuthAppBar(
        title: 'Welcome',
        isScrolled: false,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 36.h,
              ),
              EmailTextField(
                controller: _emailController,
                focusNode: _emailFocusNode,
              ),
              Spacer(),
              CustomCtaButton.text(
                text: 'NEXT STEP',
                onPressed: null,
              ),
              SizedBox(
                height: 16.h,
              ),
              CustomStrokeButton(
                onPressed: Navigator.of(context).pop,
                child: Text('BACK'),
              ),
              SizedBox(
                height: MediaQuery.paddingOf(context).bottom + 16.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
