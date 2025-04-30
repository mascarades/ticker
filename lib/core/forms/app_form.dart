import 'package:reactive_forms/reactive_forms.dart';

class AppForm extends FormGroup {
  AppForm(
    super.controls, {
    super.validators,
  }) {
    for (final control in controls.values) {
      control.valueChanges.listen(
        (value) {
          if (control.errors.keys.firstOrNull == _tempErrorKey) {
            control.removeError(_tempErrorKey);
          }
        },
      );
    }
  }

  static const _tempErrorKey = 'temp';

  void setError(String controlName, String errorText) {
    final control = controls[controlName];
    if (control != null) {
      control.setErrors({_tempErrorKey: errorText});
    }
  }
}
