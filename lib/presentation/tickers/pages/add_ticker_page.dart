import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/domain/entities/ticker/ticker_template_entity.dart';
import 'package:custom_library/presentation/tickers/cubit/add_ticker_cubit.dart';
import 'package:custom_library/presentation/tickers/cubit/add_ticker_state.dart';
import 'package:custom_library/presentation/tickers/widgets/add_ticker_form.dart';
import 'package:custom_library/presentation/tickers/widgets/select_emoji_bottom_sheet.dart';
import 'package:custom_library/presentation/tickers/widgets/ticker_duration_picker.dart';
import 'package:custom_library/presentation/widgets/buttons/custom_cta_button.dart';
import 'package:custom_library/presentation/widgets/custom_app_bar.dart';
import 'package:custom_library/presentation/widgets/text_fields/custom_reactive_text_field.dart';
import 'package:custom_library/resources/resources.dart';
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

  Future<void> _pickEmoji() async {
    final emoji = await SelectEmojiBottomSheet.show(
      context: context,
      color: _form.colorControl.value,
      emoji: _form.emojiControl.value,
    );

    final emojiName = emoji?.name;
    final emojiColor = emoji?.color;

    if (emojiName != null) {
      _form.setEmoji(emojiName);
    }

    if (emojiColor != null) {
      _form.setColor(emojiColor);
    }
  }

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
    return GestureDetector(
      onTap: _pickEmoji,
      child: Center(
        child: ReactiveValueListenableBuilder<String?>(
            formControl: _form.emojiControl,
            child: Icon(
              Icons.emoji_emotions,
              color: context.colors.mainTone800,
            ),
            builder: (context, emojiControl, child) {
              final emoji = emojiControl.value;

              if (emoji != null) {
                child = Text(
                  emoji,
                  style: TextStyle(
                    fontSize: 35.r,
                  ),
                  textAlign: TextAlign.center,
                );
              }

              return Stack(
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
                            child: child,
                          ),
                        );
                      },
                    ),
                  ),
                  if (emoji == null)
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
              );
            }),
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
                            duration: _form.durationControl.value!,
                            emoji: _form.emojiControl.value,
                            tickerColor: _form.colorControl.value,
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
