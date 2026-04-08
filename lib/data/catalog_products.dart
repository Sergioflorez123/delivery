import 'figma_images.dart';

class CatalogProduct {
  const CatalogProduct({
    required this.id,
    required this.title,
    required this.rating,
    required this.imageUrl,
    required this.description,
    required this.prepMinutes,
    required this.pricePerUnit,
    required this.initialPortion,
  });

  final int id;
  final String title;
  final String rating;
  final String imageUrl;
  /// Texto literal del diseño Figma (pantalla de detalle).
  final String description;
  final int prepMinutes;
  /// Precio por unidad; total = pricePerUnit * porción (coincide con el mock al abrir).
  final double pricePerUnit;
  /// Porción inicial como en cada diseño (1, 2 o 4).
  final int initialPortion;
}

/// Textos y datos alineados a las pantallas **product 1–4** del template Figma.
const List<CatalogProduct> kCatalogProducts = [
  CatalogProduct(
    id: 1,
    title: "Cheeseburger Wendy's Burger",
    rating: '4.9',
    imageUrl: FigmaImages.product1,
    description:
        "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
    prepMinutes: 26,
    pricePerUnit: 4.12,
    initialPortion: 2,
  ),
  CatalogProduct(
    id: 2,
    title: 'Hamburger Veggie Burger',
    rating: '4.8',
    imageUrl: FigmaImages.product2,
    description:
        'Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun.',
    prepMinutes: 14,
    pricePerUnit: 9.99,
    initialPortion: 1,
  ),
  CatalogProduct(
    id: 3,
    title: 'Hamburger Chicken Burger',
    rating: '4.6',
    imageUrl: FigmaImages.product3,
    description:
        'Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!',
    prepMinutes: 42,
    pricePerUnit: 6.24,
    initialPortion: 2,
  ),
  CatalogProduct(
    id: 4,
    title: 'Fried Chicken Burger',
    rating: '4.5',
    imageUrl: FigmaImages.product4,
    description:
        'Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.',
    prepMinutes: 14,
    pricePerUnit: 26.99 / 4,
    initialPortion: 4,
  ),
  CatalogProduct(
    id: 5,
    title: 'Combo especial Foodgo',
    rating: '4.7',
    imageUrl: FigmaImages.heroDecor,
    description:
        'A curated combo with our signature burger, golden fries, and a chilled drink—everything you need for a full meal on the go. Perfect when you want variety without choosing twice.',
    prepMinutes: 30,
    pricePerUnit: 6.25,
    initialPortion: 1,
  ),
];

CatalogProduct? productById(int id) {
  for (final p in kCatalogProducts) {
    if (p.id == id) return p;
  }
  return null;
}
