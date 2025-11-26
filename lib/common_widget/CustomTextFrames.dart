import 'package:flutter/material.dart';

class CustomTextFrames extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final double? fontsize;
  final Color? fontcolor;
  final FontWeight? fontWeight;

  // Constructor with optional parameters
  const CustomTextFrames({super.key, 
    required this.text,
    this.textAlign,
    this.fontsize,
    this.fontcolor,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(fontSize: fontsize, color: fontcolor,fontWeight: fontWeight,overflow: TextOverflow.ellipsis,),
      textAlign: textAlign ??
          TextAlign.start, // Default alignment// Default text overflow
    );
  }
}
