import 'package:flutter/cupertino.dart';

// Sized box extensions
extension SizedBoxExtension on int {
  Widget get toHeight {
    return SizedBox(
      height: toDouble(),
    );
  }

  Widget get toWidth {
    return SizedBox(
      width: toDouble(),
    );
  }
}

// Sized box with media query extension
extension SizedBoxMediaQueryExtension on double {
  Widget get toHeightMediaQuery {
    return SizedBox(
      height: toDouble(),
    );
  }

  Widget get toWidthMediaQuery {
    return SizedBox(
      width: toDouble(),
    );
  }
}

// Check if scheme is A or A prepaid or A postpaid
extension CheckScheme on String {
  bool get isSchemeA {
    return contains("a_prepaid") || contains("a_postpaid") ||
        toLowerCase() == "a";
  }
}

extension ColorExtensions on String {
  Color get hexToColor{
    final buffer = StringBuffer();
    if (length == 6 || length == 7) {
      buffer.write('80');
    } // Add full opacity (AA) if missing
  buffer.write(replaceFirst('#', '')); // Remove the '#'
  return Color(int.parse(buffer.toString(), radix: 16)); // Parse as an integer
  }
}