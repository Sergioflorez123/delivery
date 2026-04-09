import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/figma_images.dart';
import '../routes/app_routes.dart';
import '../theme/foodgo_colors.dart';
import '../widgets/cached_figma_image.dart';

/// Frame Figma: **User profile**
class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final px = (100 * MediaQuery.devicePixelRatioOf(context)).round();

    return Scaffold(
      backgroundColor: FoodgoColors.surface,
      appBar: AppBar(
        backgroundColor: FoodgoColors.surface,
        foregroundColor: FoodgoColors.textDark,
        elevation: 0,
        title: Text(
          'Perfil',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: CachedFigmaImage(
                imageUrl: FigmaImages.avatar,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                memCacheWidth: px,
                memCacheHeight: px,
                icon: Icons.person,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'Usuario Foodgo',
              style: GoogleFonts.roboto(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: FoodgoColors.textDark,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'usuario@ejemplo.com',
              style: GoogleFonts.roboto(color: FoodgoColors.textMuted),
            ),
          ),
          const SizedBox(height: 32),
          _item(Icons.location_on_outlined, 'Direcciones', onTap: () {}),
          _item(
            Icons.payment_outlined,
            'Métodos de pago',
            onTap: () => Navigator.pushNamed(context, AppRoutes.payment),
          ),
          _item(Icons.notifications_outlined, 'Notificaciones', onTap: () {}),
          _item(
            Icons.help_outline,
            'Ayuda',
            onTap: () =>
                Navigator.pushNamed(context, AppRoutes.customerSupport),
          ),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, {required VoidCallback onTap}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: FoodgoColors.primary),
        title: Text(label, style: GoogleFonts.roboto()),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
