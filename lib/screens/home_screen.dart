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
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: FoodgoColors.surface,
      extendBody: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            Navigator.pushNamed(context, AppRoutes.burgerCustomize),
        backgroundColor: FoodgoColors.primary,
        elevation: 8,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: FoodgoColors.primary,
        elevation: 8,
        height: 56 + bottomInset,
        padding: EdgeInsets.only(bottom: bottomInset),
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _DockNavItem(
                icon: Icons.home_rounded,
                selected: true,
                onTap: () {},
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.userProfile),
                icon: const Icon(Icons.person_outline_rounded, color: Colors.white),
                tooltip: 'Perfil',
              ),
            ),
            const SizedBox(width: 56),
            Expanded(
              child: IconButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.customerSupport,
                ),
                icon: const Icon(
                  Icons.headset_mic_outlined,
                  color: Colors.white,
                ),
                tooltip: 'Soporte',
              ),
            ),
            Expanded(
              child: IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.popupMessage),
                icon: const Icon(Icons.favorite_rounded, color: Colors.white),
                tooltip: 'Favoritos',
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 100 + bottomInset),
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
                          Icon(Icons.search, color: FoodgoColors.textMuted),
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
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Filtros próximamente'),
                          ),
                        );
                      },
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
                  childAspectRatio: 0.66,
                ),
                itemCount: gridProducts.length,
                itemBuilder: (context, i) {
                  final p = gridProducts[i];
                  return _FoodCard(
                    product: p,
                    thumbCacheWidth:
                        (screenW * 0.48 * dpr).round().clamp(240, 720),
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
    );
  }
}

/// Home activo con punto blanco debajo (como Figma).
class _DockNavItem extends StatelessWidget {
  const _DockNavItem({
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 26),
          if (selected) ...[
            const SizedBox(height: 4),
            Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
          ] else
            const SizedBox(height: 9),
        ],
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
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 1.12,
                  child: CachedFigmaImage(
                    imageUrl: product.imageUrl,
                    fit: BoxFit.cover,
                    memCacheWidth: thumbCacheWidth,
                    memCacheHeight: (thumbCacheWidth / 1.12).round(),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                product.cardTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.roboto(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: FoodgoColors.textDark,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                product.cardSubtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.roboto(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: FoodgoColors.textMuted,
                  height: 1.2,
                ),
              ),
              const Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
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
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: FoodgoColors.textDark,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 36,
                      minHeight: 36,
                    ),
                    onPressed: () {},
                    icon: const Icon(
                      Icons.favorite_border_rounded,
                      size: 22,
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
