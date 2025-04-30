import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomProgressIndicator extends StatelessWidget {
  const CustomProgressIndicator({
    this.isCentered = true,
    super.key,
  });

  final bool isCentered;

  @override
  Widget build(BuildContext context) {
    Widget widget = SizedBox.square(
      dimension: 40.r,
      child: CircularProgressIndicator(),
    );

    if (isCentered) {
      widget = Center(
        child: widget,
      );
    }

    return widget;
  }
}
