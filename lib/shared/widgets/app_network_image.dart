import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:test_project_tentwenty/shared/widgets/loading_indicator.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({super.key, required this.url, this.height, this.width,});

  final String url;
  final double? height, width;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      width: width ?? double.infinity,
      height: height,
      fit: BoxFit.cover,
      memCacheHeight: 300,
      maxWidthDiskCache: 600,
      fadeInDuration: const Duration(milliseconds: 500),
      placeholder: (context, url) => LoadingIndicator(),
      errorWidget: (context, url, error) => Container(
        color: Colors.grey[100],
        child: const Icon(Icons.broken_image, color: Colors.grey),
      ),
    );
  }
}
