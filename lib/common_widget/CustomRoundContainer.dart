import 'package:flutter/material.dart';

class CustomRoundContainer extends StatelessWidget {
  final double size;
  final Color? backgroundColor;
  final bool showBorder;
  final Color borderColor;
  final double borderWidth;
  final Widget? child;

  const CustomRoundContainer({
    super.key,
    required this.size,
    this.backgroundColor = Colors.transparent,
    this.showBorder = true,
    this.borderColor = Colors.black,
    this.borderWidth = 1.0,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(color: borderColor, width: borderWidth)
            : null,
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
