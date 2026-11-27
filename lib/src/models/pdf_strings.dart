/// Built-in English & বাংলা UI strings for `smart_pdf_export_kit`.
class PdfStrings {
  const PdfStrings({
    required this.exportButtonLabel,
    required this.exportingLabel,
    required this.exportedSnackBar,
    required this.exportErrorPrefix,
  });

  const PdfStrings.en()
      : exportButtonLabel = 'Export PDF',
        exportingLabel = 'Generating PDF…',
        exportedSnackBar = 'PDF ready',
        exportErrorPrefix = 'Could not generate PDF: ';

  const PdfStrings.bn()
      : exportButtonLabel = 'PDF ডাউনলোড করুন',
        exportingLabel = 'PDF তৈরি হচ্ছে…',
        exportedSnackBar = 'PDF তৈরি হয়েছে',
        exportErrorPrefix = 'PDF তৈরি করা যায়নি: ';

  final String exportButtonLabel;
  final String exportingLabel;
  final String exportedSnackBar;
  final String exportErrorPrefix;
}
