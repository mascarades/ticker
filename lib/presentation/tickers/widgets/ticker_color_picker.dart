import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TickerColorPicker extends StatefulWidget {
  const TickerColorPicker({
    required this.onColorSelected,
    super.key,
  });

  final ValueChanged<Color?> onColorSelected;

  @override
  State<TickerColorPicker> createState() => _TickerColorPickerState();
}

class _TickerColorPickerState extends State<TickerColorPicker> {
  static const _prickerColors = <Color>[
    CupertinoColors.systemPink,
    CupertinoColors.destructiveRed,
    CupertinoColors.activeOrange,
    CupertinoColors.systemYellow,
    CupertinoColors.activeGreen,
    CupertinoColors.systemMint,
    CupertinoColors.systemTeal,
    CupertinoColors.activeBlue,
    CupertinoColors.systemIndigo,
    CupertinoColors.systemPurple,
  ];

  Color? selectedColor;

  Widget _colorBuilder(BuildContext context, int index) {
    final color = _prickerColors[index];
    final circleSize = 35.r;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
        widget.onColorSelected(color);
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: circleSize,
            height: circleSize,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          if (selectedColor == color)
            Icon(
              CupertinoIcons.check_mark,
              color: CupertinoColors.white,
              size: circleSize * 0.5,
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.mainTone400,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: SizedBox(
        height: 55.r,
        child: ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 8.r),
          scrollDirection: Axis.horizontal,
          itemCount: _prickerColors.length,
          itemBuilder: _colorBuilder,
          separatorBuilder: (context, index) => SizedBox(width: 8.r),
        ),
      ),
    );
  }
}
