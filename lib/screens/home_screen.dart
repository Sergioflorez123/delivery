import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/catalog_products.dart';
import '../data/figma_images.dart';
import '../routes/app_routes.dart';
import '../theme/foodgo_colors.dart';
import '../widgets/cached_figma_image.dart';

/// Frame Figma: **home**
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _chipIndex = 0;
  static const _chips = ['All', 'Combos', 'Sliders', 'Classic'];

  @override
  Widget build(BuildContext context) {
    final gridProducts = kCatalogProducts.take(4).toList();
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final screenW = MediaQuery.sizeOf(context).width;
    final avatarPx = (60 * dpr).round();
    final heroW = ((screenW - 40).clamp(200.0, 430.0) * dpr).round().clamp(400, 900);
    final heroH = (160 * dpr).round();

    return Scaffold(
      backgroundColor: FoodgoColors.surface,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Foodgo',
                          style: GoogleFonts.lobster(
                            fontSize: 42,
                            color: FoodgoColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Order your favourite food!',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: FoodgoColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.userProfile,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: CachedFigmaImage(
                          imageUrl: FigmaImages.avatar,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                          memCacheWidth: avatarPx,
                          memCacheHeight: avatarPx,
                          icon: Icons.person,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 56,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: FoodgoColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 19,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: FoodgoColors.textDark),
                          const SizedBox(width: 10),
                          Text(
                            'Search',
                            style: GoogleFonts.roboto(
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              color: FoodgoColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Material(
                    color: FoodgoColors.primary,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.payment,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      child: const SizedBox(
                        width: 56,
                        height: 56,
                        child: Icon(Icons.tune_rounded, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: 160,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CachedFigmaImage(
                        imageUrl: FigmaImages.heroDecor,
                        fit: BoxFit.cover,
                        memCacheWidth: heroW,
                        memCacheHeight: heroH,
                      ),
                      Container(
                        alignment: Alignment.bottomCenter,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.45),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _chips.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 12),
                  itemBuilder: (context, i) {
                    final active = i == _chipIndex;
                    return ChoiceChip(
                      label: Text(_chips[i]),
                      selected: active,
                      onSelected: (_) => setState(() => _chipIndex = i),
                      selectedColor: FoodgoColors.primary,
                      labelStyle: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        color: active ? const Color(0xFFF5F5F5) : FoodgoColors.textMuted,
                      ),
                      backgroundColor: FoodgoColors.chipBg,
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 18,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.72,
                ),
                itemCount: gridProducts.length,
                itemBuilder: (context, i) {
                  final p = gridProducts[i];
                  return _FoodCard(
                    product: p,
                    thumbCacheWidth: (screenW * 0.48 * dpr).round().clamp(240, 720),
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.productById(p.id),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _HomeTabBar(
        onHome: () {},
        onUser: () => Navigator.pushNamed(context, AppRoutes.userProfile),
        onFab: () => Navigator.pushNamed(context, AppRoutes.productById(5)),
        onComment: () =>
            Navigator.pushNamed(context, AppRoutes.customerSupport),
        onHeart: () =>
            Navigator.pushNamed(context, AppRoutes.popupMessage),
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({
    required this.product,
    required this.thumbCacheWidth,
    required this.onTap,
  });

  final CatalogProduct product;
  final int thumbCacheWidth;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FoodgoColors.surface,
      borderRadius: BorderRadius.circular(20),
      elevation: 3,
      shadowColor: Colors.black26,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(
                      aspectRatio: 1.15,
                      child: CachedFigmaImage(
                        imageUrl: product.imageUrl,
                        fit: BoxFit.cover,
                        memCacheWidth: thumbCacheWidth,
                        memCacheHeight: (thumbCacheWidth / 1.15).round(),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Material(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(10),
                      child: const Padding(
                        padding: EdgeInsets.all(6),
                        child: Icon(
                          Icons.favorite_border_rounded,
                          size: 18,
                          color: FoodgoColors.textDark,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  product.title,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: FoodgoColors.textDark,
                    height: 1.25,
                  ),
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.star_rounded,
                    size: 18,
                    color: FoodgoColors.star,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    product.rating,
                    style: GoogleFonts.roboto(
                      fontWeight: FontWeight.w500,
                      color: FoodgoColors.textDark,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeTabBar extends StatelessWidget {
  const _HomeTabBar({
    required this.onHome,
    required this.onUser,
    required this.onFab,
    required this.onComment,
    required this.onHeart,
  });

  final VoidCallback onHome;
  final VoidCallback onUser;
  final VoidCallback onFab;
  final VoidCallback onComment;
  final VoidCallback onHeart;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: FoodgoColors.primary,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 88,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 28, 16, 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        onPressed: onHome,
                        icon: const Icon(Icons.home_rounded, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: onUser,
                        icon: const Icon(Icons.person_outline_rounded, color: Colors.white),
                      ),
                      const SizedBox(width: 48),
                      IconButton(
                        onPressed: onComment,
                        icon: const Icon(Icons.chat_bubble_outline_rounded, color: Colors.white),
                      ),
                      IconButton(
                        onPressed: onHeart,
                        icon: const Icon(Icons.favorite_rounded, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: -26,
                child: Material(
                  elevation: 6,
                  shadowColor: Colors.black45,
                  shape: const CircleBorder(),
                  color: FoodgoColors.primary,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onFab,
                    child: const SizedBox(
                      width: 64,
                      height: 64,
                      child: Icon(Icons.add, color: Colors.white, size: 32),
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
