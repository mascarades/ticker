import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/presentation/tickers/widgets/ticker_color_picker.dart';
import 'package:custom_library/presentation/widgets/buttons/custom_cta_button.dart';
import 'package:custom_library/presentation/widgets/custom_bottom_sheet_wraper.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

typedef EmojiConfig = ({String? name, Color? color});

class SelectEmojiBottomSheet extends StatefulWidget {
  const SelectEmojiBottomSheet({
    this.emoji,
    this.color,
    super.key,
  });

  final String? emoji;
  final Color? color;

  static Future<EmojiConfig?> show({
    required BuildContext context,
    String? emoji,
    Color? color,
  }) {
    return showMaterialModalBottomSheet<EmojiConfig>(
      context: context,
      expand: false,
      builder: (context) => CustomBottomSheetWrapper(
        isExpanded: true,
        child: SelectEmojiBottomSheet(
          emoji: emoji,
          color: color,
        ),
      ),
    );
  }

  @override
  State<SelectEmojiBottomSheet> createState() => _SelectEmojiBottomSheetState();
}

class _SelectEmojiBottomSheetState extends State<SelectEmojiBottomSheet> {
  late final ValueNotifier<EmojiConfig> _emojiConfig = ValueNotifier((name: widget.emoji, color: widget.color));

  void _updateEmojiConfig({String? updatedEmoji, Color? updatedColor}) {
    final emoji = updatedEmoji ?? _emojiConfig.value.name;
    final color = updatedColor ?? _emojiConfig.value.color;
    _emojiConfig.value = (name: emoji, color: color);
  }

  Widget _buildEmojiButton() {
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          ValueListenableBuilder(
            valueListenable: _emojiConfig,
            builder: (_, emoji, child) {
              final color = emoji.color ?? context.colors.mainTone400;

              if (emoji.name != null) {
                child = Center(
                  child: Text(
                    emoji.name!,
                    style: TextStyle(
                      fontSize: 35.r,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }

              return SizedBox.square(
                dimension: 70.r,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: child,
                ),
              );
            },
            child: Center(
              child: Icon(
                Icons.emoji_emotions,
                color: context.colors.mainTone800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emojiPicker() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: EmojiPicker(
        onEmojiSelected: (category, emoji) => _updateEmojiConfig(updatedEmoji: emoji.emoji),
        config: Config(
          checkPlatformCompatibility: true,
          emojiViewConfig: EmojiViewConfig(
            backgroundColor: context.colors.mainTone400,
            buttonMode: ButtonMode.CUPERTINO,
          ),
          viewOrderConfig: const ViewOrderConfig(
            top: EmojiPickerItem.searchBar,
            middle: EmojiPickerItem.categoryBar,
            bottom: EmojiPickerItem.emojiView,
          ),
          skinToneConfig: SkinToneConfig(
            dialogBackgroundColor: context.colors.mainTone400,
          ),
          categoryViewConfig: CategoryViewConfig(
            backgroundColor: context.colors.mainTone400,
          ),
          bottomActionBarConfig: const BottomActionBarConfig(enabled: false),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 27.r),
        _buildEmojiButton(),
        SizedBox(height: 27.r),
        TickerColorPicker(
          onColorSelected: (color) => _updateEmojiConfig(updatedColor: color),
        ),
        SizedBox(height: 27.r),
        Expanded(child: _emojiPicker()),
        SizedBox(height: 27.r),
        ValueListenableBuilder(
          valueListenable: _emojiConfig,
          builder: (context, emoji, child) {
            final hasSelection = emoji.name != null;
            return CustomCtaButton.text(
              text: 'Select',
              onPressed: hasSelection ? () => Navigator.of(context).pop(_emojiConfig.value) : null,
            );
          },
        ),
      ],
    );
  }
}
