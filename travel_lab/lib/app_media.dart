class AppMedia {
  static const _images = 'assets/images';
  static const logo = '$_images/jelajah.png';
  static const courtyard = '$_images/kampung.jpg';
  static const harbour = '$_images/harbour.jpg';
  static const studio = '$_images/menteng.jpg';

  static String barcode(String reference) => '$_images/pass_$reference.png';
}
