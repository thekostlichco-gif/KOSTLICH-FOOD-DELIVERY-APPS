import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final bool showBorder;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final double elevation;
  final Widget? child;

  const CustomCard({
    super.key,
    this.height,
    this.width,
    this.backgroundColor = Colors.white,
    this.showBorder = false,
    this.borderColor = Colors.black,
    this.borderWidth = 1.0,
    this.borderRadius = 8.0,
    this.elevation = 2.0,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: showBorder ? BorderSide(color: borderColor, width: borderWidth) : BorderSide.none,
      ),
      child: SizedBox(
        height: height,
        width: width,
        child: child,
      ),
    );
  }
}
