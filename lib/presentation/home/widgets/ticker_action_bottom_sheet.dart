import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/presentation/widgets/custom_bottom_sheet_wraper.dart';
import 'package:custom_library/presentation/widgets/custom_inkwell.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

class TickerActionBottomSheet extends StatelessWidget {
  const TickerActionBottomSheet({
    required this.onViewTicker,
    required this.onEditTicker,
    required this.onDeleteTicker,
    super.key,
  });

  final VoidCallback onViewTicker;
  final VoidCallback onEditTicker;
  final VoidCallback onDeleteTicker;

  static void show({
    required BuildContext context,
    required VoidCallback onViewTicker,
    required VoidCallback onEditTicker,
    required VoidCallback onDeleteTicker,
  }) {
    showMaterialModalBottomSheet(
      context: context,
      builder: (context) => CustomBottomSheetWrapper(
        child: TickerActionBottomSheet(
          onViewTicker: onViewTicker,
          onEditTicker: onEditTicker,
          onDeleteTicker: onDeleteTicker,
        ),
      ),
    );
  }

  Widget _buildRow(
    BuildContext context,
    String title,
    Widget icon,
    VoidCallback onTap,
  ) {
    return CustomInkwell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        onTap();
        context.router.pop();
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          SizedBox(width: 12.r),
          Text(
            title,
            style: context.textStyles.bodyBoldL,
          ),
          SizedBox(width: 12.r),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 30.r),
          _buildRow(
            context,
            'View',
            Icon(
              CupertinoIcons.ticket,
              color: context.colors.mainTone800,
            ),
            onViewTicker,
          ),
          SizedBox(height: 36.r),
          _buildRow(
            context,
            'Edit',
            Icon(
              Icons.edit,
              color: context.colors.mainTone800,
            ),
            onEditTicker,
          ),
          SizedBox(height: 36.r),
          _buildRow(
            context,
            'Delete',
            Icon(
              CupertinoIcons.delete,
              color: context.colors.systemError,
            ),
            onDeleteTicker,
          ),
        ],
      ),
    );
  }
}
