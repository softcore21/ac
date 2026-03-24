import 'package:ac/core/utils/app_export.dart';

extension HexColorExtension on String {
  /// Converts a hex string like "FF7643" or "#FF7643" to a [Color].
  Color toColor() {
    final buffer = StringBuffer();
    String cleanedHex = replaceAll('#', '').toUpperCase();

    if (cleanedHex.length == 6) {
      buffer.write('FF'); // Default alpha (100% opacity)
    } else if (cleanedHex.length == 8) {
      buffer.write('');
    } else {
      throw const FormatException('Hex color must be 6 or 8 characters long');
    }

    buffer.write(cleanedHex);
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}
