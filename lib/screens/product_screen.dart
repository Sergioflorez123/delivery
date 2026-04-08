import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/catalog_products.dart';
import '../routes/app_routes.dart';
import '../theme/foodgo_colors.dart';
import '../widgets/cached_figma_image.dart';

/// Frames Figma: **product 1** … **product 5** (detalle con texto, picante, porción y CTA).
class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key, required this.productId});

  final int productId;

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  double _spicy = 0.35;
  late int _portion;

  @override
  void initState() {
    super.initState();
    final p = productById(widget.productId);
    _portion = p?.initialPortion ?? 1;
  }

  @override
  Widget build(BuildContext context) {
    final product = productById(widget.productId);
    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Producto')),
        body: const Center(child: Text('Producto no encontrado')),
      );
    }

    final totalPrice = product.pricePerUnit * _portion;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final imgW = (MediaQuery.sizeOf(context).width - 40).clamp(200.0, 430.0);
    final detailCacheW = (imgW * dpr).round().clamp(480, 1200);

    return Scaffold(
      backgroundColor: FoodgoColors.surface,
      appBar: AppBar(
        backgroundColor: FoodgoColors.surface,
        foregroundColor: FoodgoColors.textDark,
        elevation: 0,
        centerTitle: false,
        title: const SizedBox.shrink(),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, size: 26),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Búsqueda próximamente')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.14),
                          blurRadius: 28,
                          offset: const Offset(0, 14),
                          spreadRadius: -4,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: AspectRatio(
                        aspectRatio: 1.15,
                        child: CachedFigmaImage(
                          imageUrl: product.imageUrl,
                          fit: BoxFit.cover,
                          memCacheWidth: detailCacheW,
                          memCacheHeight: (detailCacheW / 1.15).round(),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    product.title,
                    style: GoogleFonts.roboto(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: FoodgoColors.textDark,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.star_rounded, color: FoodgoColors.star, size: 22),
                      const SizedBox(width: 6),
                      Text(
                        '${product.rating} — ${product.prepMinutes} mins',
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: FoodgoColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    product.description,
                    style: GoogleFonts.roboto(
                      fontSize: 15,
                      height: 1.55,
                      color: FoodgoColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _SpicyBlock(
                          value: _spicy,
                          onChanged: (v) => setState(() => _spicy = v),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: _PortionBlock(
                          portion: _portion,
                          onDecrement: () {
                            if (_portion > 1) {
                              setState(() => _portion--);
                            }
                          },
                          onIncrement: () => setState(() => _portion++),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          _OrderBottomBar(
            priceLabel: '\$${totalPrice.toStringAsFixed(2)}',
            onOrder: () {
              Navigator.pushNamed(context, AppRoutes.payment);
            },
          ),
        ],
      ),
    );
  }
}

/// Pulgar rojo con aro blanco (como en el diseño Figma).
class _SpicyThumbShape extends SliderComponentShape {
  const _SpicyThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(26, 26);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final canvas = context.canvas;
    const innerR = 9.0;
    const ring = 2.5;
    canvas.drawCircle(center, innerR + ring, Paint()..color = Colors.white);
    canvas.drawCircle(center, innerR, Paint()..color = FoodgoColors.primary);
  }
}

class _SpicyBlock extends StatelessWidget {
  const _SpicyBlock({
    required this.value,
    required this.onChanged,
  });

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Spicy',
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: FoodgoColors.textDark,
          ),
        ),
        const SizedBox(height: 10),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: FoodgoColors.primary,
            inactiveTrackColor: FoodgoColors.sliderTrackInactive,
            overlayColor: FoodgoColors.primary.withValues(alpha: 0.12),
            trackHeight: 4,
            thumbShape: const _SpicyThumbShape(),
          ),
          child: Slider(
            value: value,
            onChanged: onChanged,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mild',
                style: GoogleFonts.roboto(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: FoodgoColors.mildGreen,
                ),
              ),
              Text(
                'Hot',
                style: GoogleFonts.roboto(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: FoodgoColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PortionBlock extends StatelessWidget {
  const _PortionBlock({
    required this.portion,
    required this.onDecrement,
    required this.onIncrement,
  });

  final int portion;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Portion',
          style: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: FoodgoColors.textDark,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _PortionButton(icon: Icons.remove, onPressed: onDecrement),
            Expanded(
              child: Center(
                child: Text(
                  '$portion',
                  style: GoogleFonts.roboto(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: FoodgoColors.textDark,
                  ),
                ),
              ),
            ),
            _PortionButton(icon: Icons.add, onPressed: onIncrement),
          ],
        ),
      ],
    );
  }
}

class _PortionButton extends StatelessWidget {
  const _PortionButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FoodgoColors.primary,
      borderRadius: BorderRadius.circular(12),
      elevation: 2,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: Colors.white, size: 22),
        ),
      ),
    );
  }
}

class _OrderBottomBar extends StatelessWidget {
  const _OrderBottomBar({
    required this.priceLabel,
    required this.onOrder,
  });

  final String priceLabel;
  final VoidCallback onOrder;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      shadowColor: Colors.black26,
      color: FoodgoColors.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                decoration: BoxDecoration(
                  color: FoodgoColors.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  priceLabel,
                  style: GoogleFonts.roboto(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Material(
                  color: FoodgoColors.orderBrown,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    onTap: onOrder,
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: Text(
                          'ORDER NOW',
                          style: GoogleFonts.roboto(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
