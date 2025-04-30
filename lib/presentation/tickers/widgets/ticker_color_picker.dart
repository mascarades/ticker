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

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 12.r,
      runSpacing: 12.r,
      children: [
        for (final color in _prickerColors)
          GestureDetector(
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
                  width: 55.r,
                  height: 55.r,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                if (selectedColor == color)
                  Icon(
                    CupertinoIcons.check_mark,
                    color: CupertinoColors.white,
                    size: 24.r,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
