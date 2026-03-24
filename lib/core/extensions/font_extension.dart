import 'package:ac/core/utils/app_export.dart';

extension ResponsiveFontSize on num {
  /// Returns a responsive font size based on screen width

  double sp(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    /// Base width: 375 (iPhone X design scale)
    return this * (width / 375);
  }
}
