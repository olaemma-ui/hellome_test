class AssetManager {
  // Singleton pattern
  static final AssetManager instance = AssetManager._();
  AssetManager._();

  String get carousel => 'assets/images/image.png';
  String get header => 'assets/images/header.png';

  String get local => 'assets/images/local.png';
  String get link => 'assets/images/link.png';
  String get international => 'assets/images/international.png';
  String get friends => 'assets/images/friends.png';
  String get ecommerce => 'assets/images/ecommerce.png';

  // SVGs
  String get gbp => 'assets/svg/flags/gbp.svg';
  String get eur => 'assets/svg/flags/eur.svg';
  String get ngn => 'assets/svg/flags/ngn.svg';
  String get usd => 'assets/svg/flags/usd.svg';
}
