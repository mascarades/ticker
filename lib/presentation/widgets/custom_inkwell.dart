import 'package:flutter/material.dart';

class CustomInkwell extends StatelessWidget {
  const CustomInkwell({
    required VoidCallback? onTap,
    EdgeInsetsGeometry contentPadding = EdgeInsets.zero,
    double? inkRadius,
    Color? materialColor,
    Color? highlightColor,
    Color? splashColor,
    ShapeBorder? shapeBorder,
    ShapeBorder? inkShapeBorder,
    BorderRadius? borderRadius,
    Widget? child,
    super.key,
  })  : _inkShapeBorder = inkShapeBorder,
        _child = child,
        _shapeBorder = shapeBorder,
        _contentPadding = contentPadding,
        _highlightColor = highlightColor,
        _materialColor = materialColor,
        _splashColor = splashColor,
        _borderRadius = borderRadius,
        _inkRadius = inkRadius,
        _onTap = onTap;

  final VoidCallback? _onTap;
  final double? _inkRadius;
  final BorderRadius? _borderRadius;
  final Color? _materialColor;
  final Color? _highlightColor;
  final Color? _splashColor;
  final EdgeInsetsGeometry _contentPadding;
  final ShapeBorder? _shapeBorder;
  final ShapeBorder? _inkShapeBorder;
  final Widget? _child;

  ShapeBorder? get customBorder {
    if (_inkShapeBorder != null) {
      return _inkShapeBorder;
    }

    if (_inkRadius == null) {
      return null;
    }

    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(_inkRadius),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: _shapeBorder == null ? _borderRadius : null,
      color: _materialColor ?? Colors.transparent,
      shape: _shapeBorder,
      child: InkWell(
        customBorder: customBorder,
        borderRadius: _borderRadius,
        highlightColor: _highlightColor,
        splashColor: _splashColor,
        onTap: _onTap,
        child: Padding(
          padding: _contentPadding,
          child: _child,
        ),
      ),
    );
  }
}
