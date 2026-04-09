import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/customize_extra_images.dart';
import '../routes/app_routes.dart';
import '../theme/foodgo_colors.dart';
import '../widgets/cached_figma_image.dart';

/// Pantalla Figma **Customize your burger** (toppings, sides, total, ORDER NOW).
class BurgerCustomizeScreen extends StatefulWidget {
  const BurgerCustomizeScreen({super.key});

  @override
  State<BurgerCustomizeScreen> createState() => _BurgerCustomizeScreenState();
}

class _BurgerCustomizeScreenState extends State<BurgerCustomizeScreen> {
  double _spicy = 0.82;
  int _portion = 2;
  final Set<String> _toppingsOn = {};
  final Set<String> _sidesOn = {};

  static const _toppings = [
    _ExtraItem('Tomato', CustomizeExtraImages.tomato),
    _ExtraItem('Onions', CustomizeExtraImages.onions),
    _ExtraItem('Pickles', CustomizeExtraImages.pickles),
    _ExtraItem('Bacons', CustomizeExtraImages.bacon),
  ];

  static const _sides = [
    _ExtraItem('Fries', CustomizeExtraImages.sideFries),
    _ExtraItem('Coleslaw', CustomizeExtraImages.sideColeslaw),
    _ExtraItem('Lettuce', CustomizeExtraImages.sideLettuce),
    _ExtraItem('Onion rings', CustomizeExtraImages.sideOnionRings),
  ];

  double get _total {
    const base = 12.49;
    return base + _portion * 2.0 + _toppingsOn.length * 0.5 + _sidesOn.length * 0.75;
  }

  void _toggle(Set<String> set, String id) {
    setState(() {
      if (set.contains(id)) {
        set.remove(id);
      } else {
        set.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FoodgoColors.surface,
      appBar: AppBar(
        backgroundColor: FoodgoColors.surface,
        foregroundColor: FoodgoColors.textDark,
        elevation: 0,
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
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          height: 240,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 22,
                                offset: const Offset(0, 10),
                                spreadRadius: -2,
                              ),
                            ],
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 8,
                              ),
                              child: Image.asset(
                                'assets/images/burger_exploded.png',
                                fit: BoxFit.contain,
                                alignment: Alignment.center,
                                filterQuality: FilterQuality.high,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                style: GoogleFonts.roboto(
                                  fontSize: 15,
                                  height: 1.35,
                                  color: FoodgoColors.textDark,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Customize',
                                    style: GoogleFonts.roboto(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 16,
                                      color: FoodgoColors.textDark,
                                    ),
                                  ),
                                  const TextSpan(
                                    text:
                                        ' Your Burger to Your Tastes. Ultimate Experience',
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Spicy',
                              style: GoogleFonts.roboto(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: FoodgoColors.textDark,
                              ),
                            ),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: FoodgoColors.primary,
                                inactiveTrackColor: FoodgoColors.sliderTrackInactive,
                                overlayColor:
                                    FoodgoColors.primary.withValues(alpha: 0.12),
                                trackHeight: 4,
                                thumbShape: const _CustomizeThumbShape(),
                              ),
                              child: Slider(
                                value: _spicy,
                                onChanged: (v) => setState(() => _spicy = v),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Mild',
                                  style: GoogleFonts.roboto(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: FoodgoColors.mildGreen,
                                  ),
                                ),
                                Text(
                                  'Hot',
                                  style: GoogleFonts.roboto(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: FoodgoColors.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Portion',
                              style: GoogleFonts.roboto(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: FoodgoColors.textDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                _MiniPortionBtn(
                                  icon: Icons.remove,
                                  onPressed: () {
                                    if (_portion > 1) {
                                      setState(() => _portion--);
                                    }
                                  },
                                ),
                                Expanded(
                                  child: Text(
                                    '$_portion',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.roboto(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w600,
                                      color: FoodgoColors.textDark,
                                    ),
                                  ),
                                ),
                                _MiniPortionBtn(
                                  icon: Icons.add,
                                  onPressed: () => setState(() => _portion++),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Toppings',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: FoodgoColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _HorizontalExtraRow(
                    height: 176,
                    items: _toppings,
                    selected: _toppingsOn,
                    onToggle: (id) => _toggle(_toppingsOn, id),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Side options',
                    style: GoogleFonts.roboto(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: FoodgoColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _HorizontalExtraRow(
                    height: 176,
                    items: _sides,
                    selected: _sidesOn,
                    onToggle: (id) => _toggle(_sidesOn, id),
                  ),
                ],
              ),
            ),
          ),
          _CustomizeBottomBar(
            total: _total,
            onOrder: () {
              Navigator.pushNamed(context, AppRoutes.payment);
            },
          ),
        ],
      ),
    );
  }
}

/// Fila horizontal de extras con separadores verticales solo **entre** tarjetas (sin raya a la izquierda de la primera).
class _HorizontalExtraRow extends StatelessWidget {
  const _HorizontalExtraRow({
    required this.height,
    required this.items,
    required this.selected,
    required this.onToggle,
  });

  final double height;
  final List<_ExtraItem> items;
  final Set<String> selected;
  final void Function(String id) onToggle;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final memCachePx = (118 * dpr).round().clamp(200, 500);

    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        clipBehavior: Clip.none,
        itemCount: items.length,
        separatorBuilder: (context, index) =>
            _BetweenCardsDivider(height: height),
        itemBuilder: (context, i) {
          final item = items[i];
          return _ExtraCard(
            item: item,
            selected: selected.contains(item.id),
            memCachePx: memCachePx,
            onToggle: () => onToggle(item.id),
          );
        },
      ),
    );
  }
}

class _BetweenCardsDivider extends StatelessWidget {
  const _BetweenCardsDivider({required this.height});

  final double height;

  static const double _gapWidth = 14;

  @override
  Widget build(BuildContext context) {
    final lineHeight = (height * 0.72).clamp(96.0, 140.0);
    return SizedBox(
      width: _gapWidth,
      height: height,
      child: Center(
        child: Container(
          width: 2,
          height: lineHeight,
          decoration: BoxDecoration(
            color: FoodgoColors.primary.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(1),
          ),
        ),
      ),
    );
  }
}

class _ExtraItem {
  const _ExtraItem(this.id, this.imageUrl);
  final String id;
  /// URL de red o ruta `assets/...` (side options).
  final String imageUrl;
}

class _CustomizeThumbShape extends SliderComponentShape {
  const _CustomizeThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(24, 24);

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

class _MiniPortionBtn extends StatelessWidget {
  const _MiniPortionBtn({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FoodgoColors.primary,
      borderRadius: BorderRadius.circular(10),
      elevation: 2,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

class _ExtraCard extends StatelessWidget {
  const _ExtraCard({
    required this.item,
    required this.selected,
    required this.memCachePx,
    required this.onToggle,
  });

  final _ExtraItem item;
  final bool selected;
  final int memCachePx;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 124,
      child: Material(
        elevation: 4,
        shadowColor: Colors.black26,
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onToggle,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.all(6),
                  alignment: Alignment.center,
                  child: item.imageUrl.startsWith('assets/')
                      ? Image.asset(
                          item.imageUrl,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high,
                        )
                      : CachedFigmaImage(
                          imageUrl: item.imageUrl,
                          fit: BoxFit.contain,
                          memCacheWidth: memCachePx,
                          memCacheHeight: memCachePx,
                        ),
                ),
              ),
              Container(
                color: FoodgoColors.orderBrown,
                padding: const EdgeInsets.fromLTRB(10, 10, 8, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.id,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.roboto(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Material(
                      color: FoodgoColors.primary,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onToggle,
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            selected ? Icons.check : Icons.add,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CustomizeBottomBar extends StatelessWidget {
  const _CustomizeBottomBar({
    required this.total,
    required this.onOrder,
  });

  final double total;
  final VoidCallback onOrder;

  @override
  Widget build(BuildContext context) {
    final price = total.toStringAsFixed(2);

    return Material(
      elevation: 10,
      color: FoodgoColors.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total',
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: FoodgoColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: r'$',
                          style: GoogleFonts.roboto(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: FoodgoColors.primary,
                          ),
                        ),
                        TextSpan(
                          text: price,
                          style: GoogleFonts.roboto(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: FoodgoColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: FoodgoColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 2,
                  ),
                  onPressed: onOrder,
                  child: Text(
                    'ORDER NOW',
                    style: GoogleFonts.roboto(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: Colors.white,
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
