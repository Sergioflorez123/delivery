/// Rutas: una pantalla Flutter por cada frame principal del archivo Figma.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String product = '/product';
  static const String payment = '/payment';
  static const String popupMessage = '/popup-message';
  static const String userProfile = '/user-profile';
  static const String customerSupport = '/customer-support';
  /// Personalizar burger (frame Figma con toppings / side options).
  static const String burgerCustomize = '/burger-customize';

  static String productById(int id) => '$product/$id';
}
