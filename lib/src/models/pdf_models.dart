import 'dart:typed_data';

/// Summary KPI pill rendered above a PDF ledger table.
class PdfSummaryMetric {
  const PdfSummaryMetric({required this.label, required this.value});

  final String label;
  final String value;
}

/// Specification for a tabular ledger / khata / expense PDF report.
class PdfLedgerReportSpec {
  const PdfLedgerReportSpec({
    required this.title,
    required this.headers,
    required this.rows,
    this.subtitle,
    this.appName = 'App',
    this.generatedAtText,
    this.summaryMetrics = const <PdfSummaryMetric>[],
  });

  final String title;
  final String? subtitle;
  final String appName;
  final String? generatedAtText;
  final List<PdfSummaryMetric> summaryMetrics;
  final List<String> headers;
  final List<List<String>> rows;
}

/// Single line item in an invoice or POS receipt PDF.
class PdfReceiptLineItem {
  const PdfReceiptLineItem({
    required this.description,
    required this.quantityText,
    required this.amountText,
  });

  final String description;
  final String quantityText;
  final String amountText;
}

/// Specification for an invoice or POS receipt PDF.
class PdfReceiptSpec {
  const PdfReceiptSpec({
    required this.storeOrAppName,
    required this.receiptNumber,
    required this.dateText,
    required this.items,
    required this.totalLabel,
    required this.totalValue,
    this.customerName,
    this.footerNote,
  });

  final String storeOrAppName;
  final String receiptNumber;
  final String dateText;
  final String? customerName;
  final List<PdfReceiptLineItem> items;
  final String totalLabel;
  final String totalValue;
  final String? footerNote;
}

/// Specification for converting 1..N scanned page images (+ optional OCR notes)
/// into a multi-page A4 PDF document.
class PdfScannedDocSpec {
  const PdfScannedDocSpec({
    required this.title,
    required this.pageImages,
    this.ocrSummaryText,
    this.appName = 'Scanner',
  });

  final String title;
  final List<Uint8List> pageImages;
  final String? ocrSummaryText;
  final String appName;
}
