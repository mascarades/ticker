import 'package:custom_library/presentation/auth/widgets/welcome_form.dart';
import 'package:custom_library/presentation/auth/widgets/email_text_field.dart';
import 'package:custom_library/presentation/widgets/buttons/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reactive_forms/reactive_forms.dart';

class WelcomeEmailPart extends StatelessWidget {
  const WelcomeEmailPart({
    required this.form,
    required this.emailFocusNode,
    required this.onNext,
    required this.onBack,
    super.key,
  });

  final WelcomeForm form;
  final FocusNode emailFocusNode;
  final VoidCallback onNext;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 36.h,
        ),
        EmailTextField(
          formControl: form.emailControl,
          focusNode: emailFocusNode,
          validationMessages: {
            'required': (_) => 'Необходимо указать email',
            'email': (_) => 'Неверный формат email',
          },
        ),
        Spacer(),
        ReactiveValueListenableBuilder<String>(
            formControl: form.emailControl,
            builder: (_, control, __) {
              return CustomCtaButton.text(
                text: 'NEXT STEP',
                onPressed: control.valid ? onNext : null,
              );
            }),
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
