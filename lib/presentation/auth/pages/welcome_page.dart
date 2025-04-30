import 'package:auto_route/auto_route.dart';
import 'package:custom_library/presentation/auth/widgets/welcome_form.dart';
import 'package:custom_library/presentation/auth/widgets/auth_app_bar.dart';
import 'package:custom_library/presentation/auth/widgets/welcome_email_part.dart';
import 'package:custom_library/presentation/auth/widgets/welcome_password_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reactive_forms/reactive_forms.dart';

@RoutePage()
class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  final ValueNotifier<bool> _isScrolledNotifier = ValueNotifier<bool>(false);
  final FocusNode _emailFocusNode = FocusNode();

  void _goToNextSte() {
    _isScrolledNotifier.value = true;
  }

  void _createAccount() {}

  void _backToFirstStep() {
    _isScrolledNotifier.value = false;
  }

  void _backToAuth() {
    Navigator.of(context).pop();
  }

  final WelcomeForm _form = WelcomeForm();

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
  void dispose() {
    _emailFocusNode.dispose();
    _isScrolledNotifier.dispose();
    _form.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _form.unfocus(),
      child: ValueListenableBuilder(
        valueListenable: _isScrolledNotifier,
        builder: (_, isScrolled, child) {
          return Scaffold(
            appBar: AuthAppBar(
              title: 'Welcome',
              isScrolled: isScrolled,
            ),
            body: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: ReactiveForm(
                  formGroup: _form,
                  child: LayoutBuilder(
                    builder: (_, constraints) {
                      return SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: constraints.maxHeight,
                          ),
                          child: IntrinsicHeight(
                            child: !isScrolled
                                ? WelcomeEmailPart(
                                    form: _form,
                                    emailFocusNode: _emailFocusNode,
                                    onNext: _goToNextSte,
                                    onBack: _backToAuth,
                                  )
                                : WelcomePasswordPart(
                                    form: _form,
                                    onCreateAccount: _createAccount,
                                    onBack: _backToFirstStep,
                                  ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
