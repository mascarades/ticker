import 'package:custom_library/presentation/auth/widgets/welcome_form.dart';
import 'package:custom_library/presentation/auth/widgets/password_text_field.dart';
import 'package:custom_library/presentation/widgets/buttons/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reactive_forms/reactive_forms.dart';

class WelcomePasswordPart extends StatelessWidget {
  const WelcomePasswordPart({
    required this.form,
    required this.onCreateAccount,
    required this.onBack,
    super.key,
  });

  final WelcomeForm form;
  final VoidCallback onCreateAccount;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 36.h,
        ),
        PasswordTextField(
          formControl: form.passwordControl,
          autofocus: true,
          validationMessages: {
            'required': (_) => 'Необходимо указать пароль',
            'minLength': (_) => 'Слишком короткий пароль',
          },
        ),
        SizedBox(
          height: 24.h,
        ),
        PasswordTextField(
          formControl: form.confirmPasswordControl,
          validationMessages: {
            'mustMatch': (_) => 'Пароли не совпадают',
          },
        ),
        Spacer(),
        SizedBox(
          height: 16.h,
        ),
        ReactiveFormConsumer(
          builder: (_, from, __) {
            return CustomCtaButton.text(
              text: 'CREATE ACCOUNT',
              onPressed: from.valid ? onCreateAccount : null,
            );
          },
        ),
        SizedBox(
          height: 16.h,
        ),
        CustomStrokeButton(
          onPressed: onBack,
          child: Text('BACK'),
        ),
        SizedBox(
          height: MediaQuery.paddingOf(context).bottom + 16.r,
        ),
      ],
    );
  }
}
