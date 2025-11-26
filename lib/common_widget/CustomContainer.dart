import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final bool showBorder;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final List<BoxShadow>? boxShadow;
  final Gradient? gradient;
  final AlignmentGeometry? alignment;

  const CustomContainer({
    super.key,
    this.height,
    this.width,
    this.backgroundColor = Colors.transparent,
    this.showBorder = true,
    this.borderColor = Colors.black,
    this.borderWidth = 1.0,
    this.borderRadius = 0.0,
    this.child,
    this.padding,
    this.margin,
    this.boxShadow,
    this.gradient,
    this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      margin: margin,
      padding: padding,
      alignment: alignment,
      decoration: BoxDecoration(
        color: backgroundColor,
        gradient: gradient,
        border: showBorder
            ? Border.all(color: borderColor, width: borderWidth)
            : null,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: boxShadow,
      ),
      child: child,
    );
  }
}
