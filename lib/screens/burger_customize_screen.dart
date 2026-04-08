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
    _ExtraItem('Fries', CustomizeExtraImages.fries),
    _ExtraItem('Coleslaw', CustomizeExtraImages.coleslaw),
    _ExtraItem('Salad', CustomizeExtraImages.salad),
    _ExtraItem('Onion', CustomizeExtraImages.onionRings),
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
                  SizedBox(
                    height: 176,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _toppings.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, i) {
                        final t = _toppings[i];
                        final on = _toppingsOn.contains(t.id);
                        return _ExtraCard(
                          item: t,
                          selected: on,
                          memCachePx: (118 * MediaQuery.devicePixelRatioOf(context))
                              .round()
                              .clamp(200, 500),
                          onToggle: () => _toggle(_toppingsOn, t.id),
                        );
                      },
                    ),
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
                  SizedBox(
                    height: 176,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _sides.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemBuilder: (context, i) {
                        final s = _sides[i];
                        final on = _sidesOn.contains(s.id);
                        return _ExtraCard(
                          item: s,
                          selected: on,
                          memCachePx: (118 * MediaQuery.devicePixelRatioOf(context))
                              .round()
                              .clamp(200, 500),
                          onToggle: () => _toggle(_sidesOn, s.id),
                        );
                      },
                    ),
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

class _ExtraItem {
  const _ExtraItem(this.id, this.imageUrl);
  final String id;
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
                  child: CachedFigmaImage(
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
