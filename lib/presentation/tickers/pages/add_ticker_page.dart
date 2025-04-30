import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/domain/entities/ticker/ticker_template_entity.dart';
import 'package:custom_library/presentation/tickers/cubit/add_ticker_cubit.dart';
import 'package:custom_library/presentation/tickers/cubit/add_ticker_state.dart';
import 'package:custom_library/presentation/tickers/widgets/add_ticker_form.dart';
import 'package:custom_library/presentation/tickers/widgets/ticker_color_picker.dart';
import 'package:custom_library/presentation/tickers/widgets/ticker_duration_picker.dart';
import 'package:custom_library/presentation/widgets/buttons/custom_cta_button.dart';
import 'package:custom_library/presentation/widgets/custom_app_bar.dart';
import 'package:custom_library/presentation/widgets/text_fields/custom_reactive_text_field.dart';
import 'package:custom_library/resources/resources.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:reactive_forms/reactive_forms.dart';

@RoutePage()
class AddTickerPage extends StatefulWidget {
  const AddTickerPage({super.key});

  @override
  State<AddTickerPage> createState() => _AddTickerPageState();
}

class _AddTickerPageState extends State<AddTickerPage> {
  final _form = AddTickerForm();
  final cubit = locator<AddTickerCubit>();

  Future<void> _showDialog() async {
    Duration duration = _form.durationControl.value ?? _form.initialDuration;
    await showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 300,
        margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: SafeArea(
          top: false,
          child: CupertinoTheme(
            data: CupertinoThemeData(
              textTheme: CupertinoTextThemeData(
                dateTimePickerTextStyle: context.textStyles.bodyS,
                // pickerTextStyle: context.textStyles.captionL.copyWith(
                //   color: context.colors.primaryContent,
                // ),
                actionTextStyle: context.textStyles.captionL.copyWith(
                  color: context.colors.primaryContent,
                ),
                actionSmallTextStyle: context.textStyles.captionL.copyWith(
                  color: context.colors.primaryContent,
                ),
                tabLabelTextStyle: context.textStyles.captionL.copyWith(
                  color: context.colors.primaryContent,
                ),
                textStyle: context.textStyles.captionL.copyWith(
                  color: context.colors.primaryContent,
                ),
              ),
            ),
            child: CupertinoTimerPicker(
              mode: CupertinoTimerPickerMode.hms,
              initialTimerDuration: duration,
              onTimerDurationChanged: (d) => duration = d,
            ),
          ),
        ),
      ),
    );
    _form.setDuration(duration);
  }

  Widget _buildEmojiButton() {
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          SizedBox.square(
            dimension: 70.r,
            child: ReactiveValueListenableBuilder<Color?>(
              formControl: _form.colorControl,
              builder: (_, colorControl, __) {
                return DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorControl.value ?? context.colors.mainTone400,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.emoji_emotions,
                      color: context.colors.mainTone800,
                    ),
                  ),
                  // child: Center(
                  //   child: Text(
                  //     '😏',
                  //     style: TextStyle(
                  //       fontSize: 40.r,
                  //       color: context.colors.primaryBg,
                  //     ),
                  //     // textAlign: TextAlign.center,
                  //   ),
                  // ),
                );
              },
            ),
          ),
          SizedBox.square(
            dimension: 24.r,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.colors.primaryBrand1,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: EdgeInsets.all(2.r),
                child: SvgPicture.asset(
                  Svgs.plus,
                  colorFilter: ColorFilter.mode(
                    context.colors.primaryBg,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emojiPicker() {
    return EmojiPicker(
      // onEmojiSelected: (Category category, Emoji emoji) {
      //   // Do something when emoji is tapped (optional)
      // },
      onBackspacePressed: () {
        // Do something when the user taps the backspace button (optional)
        // Set it to null to hide the Backspace-Button
      },
      // textEditingController:
      //     textEditingController, // pass here the same [TextEditingController] that is connected to your input field, usually a [TextFormField]
      config: Config(
        height: 256,
        // : const Color(0xFFF2F2F2),
        checkPlatformCompatibility: true,
        emojiViewConfig: EmojiViewConfig(
            // Issue: https://github.com/flutter/flutter/issues/28894
            // emojiSizeMax: 28 * (foundation.defaultTargetPlatform == TargetPlatform.iOS ? 1.20 : 1.0),
            ),
        viewOrderConfig: const ViewOrderConfig(
          top: EmojiPickerItem.categoryBar,
          middle: EmojiPickerItem.emojiView,
          bottom: EmojiPickerItem.searchBar,
        ),
        skinToneConfig: const SkinToneConfig(),
        categoryViewConfig: const CategoryViewConfig(),
        bottomActionBarConfig: const BottomActionBarConfig(),
        searchViewConfig: const SearchViewConfig(),
      ),
    );
  }

  Widget _buildButton() {
    return BlocConsumer(
        listener: (context, state) {
          if (state is AddTickerSuccess) {
            context.router.pop();
          } else if (state is AddTickerError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Оййййой')));
          }
        },
        bloc: cubit,
        builder: (context, state) {
          return ReactiveFormConsumer(
            builder: (_, form, __) {
              if (form.valid) {}
              return CustomCtaButton.text(
                text: 'Create',
                onPressed: form.valid
                    ? () => cubit.createTicker(
                          TickerTemplateEntity(
                            title: _form.titleControl.value!,
                            emoji: _form.emojiControl.value!,
                            duration: _form.durationControl.value!,
                            tickerColor: _form.colorControl.value!,
                            description: _form.descriptionControl.value,
                          ),
                        )
                    : null,
                isLoading: state is AddTickerLoading,
              );
            },
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _form.unfocus(),
      child: Scaffold(
        appBar: CustomAppBar(
          titleText: 'Add Ticker',
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: ReactiveForm(
                        formGroup: _form,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // CustomReactiveTextField(formControl: formControl),
                            _buildEmojiButton(),
                            SizedBox(
                              height: 16.r,
                            ),
                            CustomReactiveTextField(
                              hintText: 'Ticker name',
                              formControl: _form.titleControl,
                              validationMessages: {
                                'required': (_) => 'Необходимо указать название тикера',
                              },
                            ),
                            SizedBox(
                              height: 16.r,
                            ),

                            CustomReactiveTextField(
                              hintText: 'Ticker description',
                              maxLines: null,
                              formControl: _form.descriptionControl,
                            ),
                            SizedBox(
                              height: 16.r,
                            ),
                            ReactiveValueListenableBuilder(
                                formControl: _form.durationControl,
                                builder: (_, control, __) {
                                  return TickerDurationPicker(
                                    duration: control.value ?? _form.initialDuration,
                                    onTap: _showDialog,
                                  );
                                }),
                            SizedBox(
                              height: 16.r,
                            ),
                            TickerColorPicker(
                              onColorSelected: (color) {
                                if (color != null) {
                                  _form.setColor(color);
                                }
                              },
                            ),
                            SizedBox(
                              height: 16.r,
                            ),
                            Spacer(),

                            _buildButton(),
                            SizedBox(
                              height: 16.r,
                            ),
                          ],
                        ),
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
  }
}
