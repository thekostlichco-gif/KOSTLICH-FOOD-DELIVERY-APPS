import 'package:flutter/material.dart';

import 'package:shimmer/shimmer.dart';

class CustomImageNetwork extends StatelessWidget {
  final String path;
  final double width;
  final double height;
  final BoxFit fit;
  final Color? color;

  const CustomImageNetwork({
    required this.path,
    required this.width,
    required this.height,
    required this.fit,
    this.color,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      (path.isNotEmpty) ? path : "",
      width: width,
      height: height,
      fit: fit,
      color: color,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return AnimatedOpacity(
            opacity: 1.0,
            duration: Duration(milliseconds: 100),
            child: child,
          );
        }

        // **Shimmer effect while loading**
        return Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
        );
      },
    );
  }
}



/*
class image_network extends StatelessWidget {
  final String path;
  final double width;
  final double height;
  final BoxFit fit;
  final Color? color;

  image_network({required this.path,
    required this.width,
    required this.height,
    required this.fit, this.color});

  @override
  Widget build(BuildContext context) {
    return Image.network(path,
      width: width,
      height: height,
      fit: fit,
      color: color,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Center(
          child: CircularProgressIndicator(
            value: loadingProgress.expectedTotalBytes != null
                ? loadingProgress.cumulativeBytesLoaded /
                (loadingProgress.expectedTotalBytes ?? 1)
                : null,
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Icon(Icons.broken_image, size: 100, color: Colors.grey);
      },);
  }
}*/
