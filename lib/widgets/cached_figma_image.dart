import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../theme/foodgo_colors.dart';

/// Imágenes remotas de Figma con **caché en disco** (segunda vez casi instantáneo).
///
/// [memCacheWidth] / [memCacheHeight] bajan píxeles decodificados → menos RAM y decode más rápido.
class CachedFigmaImage extends StatelessWidget {
  const CachedFigmaImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.memCacheWidth,
    this.memCacheHeight,
    this.icon = Icons.fastfood,
  });

  final String imageUrl;
  final BoxFit fit;
  final double? width;
  final double? height;
  final int? memCacheWidth;
  final int? memCacheHeight;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit,
      width: width,
      height: height,
      memCacheWidth: memCacheWidth,
      memCacheHeight: memCacheHeight,
      fadeInDuration: const Duration(milliseconds: 180),
      fadeOutDuration: Duration.zero,
      placeholder: (context, url) => _Placeholder(width: width, height: height),
      errorWidget: (context, url, error) =>
          _ErrorBox(width: width, height: height, icon: icon),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({this.width, this.height});

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: FoodgoColors.chipBg,
      alignment: Alignment.center,
      child: const SizedBox(
        width: 26,
        height: 26,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: FoodgoColors.primary,
        ),
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({this.width, this.height, required this.icon});

  final double? width;
  final double? height;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: FoodgoColors.chipBg,
      alignment: Alignment.center,
      child: Icon(icon, size: 40, color: FoodgoColors.textMuted),
    );
  }
}
