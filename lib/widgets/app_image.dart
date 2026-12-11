
import 'package:flutter/material.dart';

import '../data/app_images.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackPath,
  });

  final String? imagePath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final String? fallbackPath;

  bool get _isNetworkImage {
    final path = imagePath?.trim() ?? '';

    return path.startsWith('http://') ||
        path.startsWith('https://');
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(
        Icons.image_not_supported_outlined,
        color: Colors.grey.shade500,
        size: 35,
      ),
    );
  }

  Widget _buildFallback() {
    final fallback = (fallbackPath?.trim().isNotEmpty ?? false)
        ? fallbackPath!.trim()
        : AppImages.placeholder;

    return Image.asset(
      fallback,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return _buildErrorPlaceholder();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final path = imagePath?.trim() ?? '';


    if (path.isEmpty) {
      return _buildFallback();
    }


    if (_isNetworkImage) {
      return Image.network(
        path,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallback();
        },
      );
    }


    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return _buildFallback();
      },
    );
  }
}
