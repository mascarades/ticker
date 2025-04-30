import 'dart:ui';

import 'package:reactive_forms/reactive_forms.dart';

class AddTickerForm extends FormGroup {
  AddTickerForm()
      : super(
          {
            titleKey: FormControl<String>(
              validators: [
                Validators.required,
              ],
            ),
            emojiKey: FormControl<String>(
              value: '😏',
              validators: [
                Validators.required,
              ],
            ),
            descriptionKey: FormControl<String>(),
            colorKey: FormControl<Color>(),
            durationKey: FormControl<Duration>(value: _initialDuration),
          },
        );

  static const titleKey = 'title';
  static const emojiKey = 'emoji';
  static const descriptionKey = 'descriptionKey';
  static const colorKey = 'colorKey';
  static const durationKey = 'durationKey';

  static const _initialDuration = Duration(minutes: 40);
  Duration get initialDuration => _initialDuration;

  FormControl<String> get titleControl => control(titleKey) as FormControl<String>;
  FormControl<String> get emojiControl => control(emojiKey) as FormControl<String>;
  FormControl<String?> get descriptionControl => control(descriptionKey) as FormControl<String?>;
  FormControl<Color> get colorControl => control(colorKey) as FormControl<Color>;
  FormControl<Duration> get durationControl => control(durationKey) as FormControl<Duration>;

  void setTitle(String value) => control(titleKey).value = value;
  void setEmoji(String value) => control(emojiKey).value = value;
  void setDescription(String value) => control(descriptionKey).value = value;
  void setColor(Color value) => control(colorKey).value = value;
  void setDuration(Duration value) => control(durationKey).value = value;
}
