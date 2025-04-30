import 'package:custom_library/core/forms/mutch_validator.dart';
import 'package:reactive_forms/reactive_forms.dart';

class WelcomeForm extends FormGroup {
  WelcomeForm()
      : super(
          {
            emailKey: FormControl<String>(
              validators: [
                Validators.required,
                Validators.email,
              ],
            ),
            passwordKey: FormControl<String>(
              validators: [
                Validators.required,
                Validators.minLength(8),
              ],
            ),
            confirmPasswordKey: FormControl<String>(),
          },
          validators: [
            MatchValidator(passwordKey, confirmPasswordKey),
          ],
        );

  static const emailKey = 'email';
  static const passwordKey = 'password';
  static const confirmPasswordKey = 'confirmPassword';

  FormControl<String> get emailControl => control(emailKey) as FormControl<String>;
  FormControl<String> get passwordControl => control(passwordKey) as FormControl<String>;
  FormControl<String> get confirmPasswordControl => control(confirmPasswordKey) as FormControl<String>;

  void setEmail(String value) => control(emailKey).value = value;
  void setPassword(String value) => control(passwordKey).value = value;
  void setConfirmPassword(String value) => control(confirmPasswordKey).value = value;
}
