import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;

/// Font configuration for `smart_pdf_export_kit`.
///
/// When [supportsUnicode] is `false` (default built-in PDF Helvetica),
/// [PdfTextGuard] automatically converts `₹`, `৳`, Bangla digits, and
/// non-Latin1 glyphs so `package:pdf` never crashes with font exceptions.
/// Pass [PdfFontPack.fromAssets] with a Noto Sans Bengali / Hind Siliguri TTF
/// to render full native বাংলা script.
class PdfFontPack {
  const PdfFontPack.standard()
      : regular = null,
        bold = null,
        supportsUnicode = false;

  const PdfFontPack.custom({required pw.Font this.regular, pw.Font? bold})
      : bold = bold ?? regular,
        supportsUnicode = true;

  final pw.Font? regular;
  final pw.Font? bold;
  final bool supportsUnicode;

  static Future<PdfFontPack> fromAssets({
    required String regularAssetPath,
    String? boldAssetPath,
  }) async {
    final regData = await rootBundle.load(regularAssetPath);
    final regFont = pw.Font.ttf(regData);
    pw.Font? boldFont;
    if (boldAssetPath != null) {
      final boldData = await rootBundle.load(boldAssetPath);
      boldFont = pw.Font.ttf(boldData);
    }
    return PdfFontPack.custom(regular: regFont, bold: boldFont);
  }

  pw.ThemeData? toTheme() {
    if (!supportsUnicode || regular == null) return null;
    return pw.ThemeData.withFont(base: regular, bold: bold ?? regular);
  }

  String guard(String input) =>
      supportsUnicode ? input : PdfTextGuard.sanitizeForLatin1(input);
}

/// Prevents `Helvetica has no Unicode support` crashes when generating PDFs
/// without an embedded Unicode TTF font.
class PdfTextGuard {
  const PdfTextGuard._();

  static const Map<String, String> _banglaDigitMap = <String, String>{
    '০': '0',
    '১': '1',
    '২': '2',
    '৩': '3',
    '৪': '4',
    '৫': '5',
    '৬': '6',
    '৭': '7',
    '৮': '8',
    '৯': '9',
  };

  static String sanitizeForLatin1(String input) {
    if (input.isEmpty) return input;
    var s = input
        .replaceAll('₹', 'Rs. ')
        .replaceAll('৳', 'Tk. ')
        .replaceAll('•', '-')
        .replaceAll('—', '-')
        .replaceAll('–', '-')
        .replaceAll('…', '...');

    _banglaDigitMap.forEach((String bn, String ascii) {
      s = s.replaceAll(bn, ascii);
    });

    final buf = StringBuffer();
    for (final rune in s.runes) {
      if (rune == 0x0A || rune == 0x0D || (rune >= 0x20 && rune <= 0xFF)) {
        buf.writeCharCode(rune);
      } else {
        buf.write('?');
      }
    }
    return buf.toString();
  }
}
