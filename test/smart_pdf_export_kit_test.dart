import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_pdf_export_kit/smart_pdf_export_kit.dart';

void main() {
  test(
    'PdfTextGuard converts ₹, ৳, and বাংলা digits safely for standard fonts',
    () {
      final safe = PdfTextGuard.sanitizeForLatin1('মোট খরচ: ₹১,২৫০ / ৳৫০০');
      expect(safe, contains('Rs. 1,250'));
      expect(safe, contains('Tk. 500'));
    },
  );

  test(
    'SmartPdfExporter builds valid PDF bytes even with ₹/৳/বাংলা input',
    () async {
      final ledgerBytes = await SmartPdfExporter.buildLedgerReport(
        const PdfLedgerReportSpec(
          title: 'Monthly Khata — নভেম্বর ২০২৬',
          subtitle: 'Total summary',
          appName: 'Khoroch Diary',
          summaryMetrics: <PdfSummaryMetric>[
            PdfSummaryMetric(label: 'Income', value: '₹২৫,০০০'),
            PdfSummaryMetric(label: 'Expense', value: '₹৮,৪০০'),
          ],
          headers: <String>['Date', 'Category', 'Amount'],
          rows: <List<String>>[
            <String>['28 Nov', 'Groceries', '₹1,200'],
            <String>['27 Nov', 'Transport', '৳350'],
          ],
        ),
      );
      expect(ledgerBytes.length, greaterThan(500));
      expect(ascii.decode(ledgerBytes.sublist(0, 4)), '%PDF');

      final receiptBytes = await SmartPdfExporter.buildReceipt(
        const PdfReceiptSpec(
          storeOrAppName: 'Smart POS',
          receiptNumber: 'INV-101',
          dateText: '2026-11-28',
          items: <PdfReceiptLineItem>[
            PdfReceiptLineItem(
              description: 'Tea Pack',
              quantityText: '2',
              amountText: '₹240',
            ),
          ],
          totalLabel: 'Grand Total',
          totalValue: '₹240',
        ),
      );
      expect(ascii.decode(receiptBytes.sublist(0, 4)), '%PDF');

      // Minimal valid 1x1 PNG
      final tinyPng = base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
      );
      final scanBytes = await SmartPdfExporter.buildScannedDocument(
        PdfScannedDocSpec(
          title: 'Prescription Scan',
          pageImages: <Uint8List>[tinyPng],
          ocrSummaryText: 'Tab Paracetamol 500mg twice daily',
        ),
      );
      expect(ascii.decode(scanBytes.sublist(0, 4)), '%PDF');
    },
  );

  testWidgets('PdfExportButton exports PDF and invokes callback', (
    WidgetTester tester,
  ) async {
    Uint8List? exported;
    String? exportedName;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PdfExportButton(
            fileName: 'report.pdf',
            strings: const PdfStrings.bn(),
            buildPdfBytes: () => SmartPdfExporter.buildReceipt(
              const PdfReceiptSpec(
                storeOrAppName: 'Shop',
                receiptNumber: '1',
                dateText: 'Today',
                items: <PdfReceiptLineItem>[],
                totalLabel: 'Total',
                totalValue: '₹0',
              ),
            ),
            onExported: (Uint8List bytes, String name) async {
              exported = bytes;
              exportedName = name;
            },
          ),
        ),
      ),
    );

    expect(find.text('PDF ডাউনলোড করুন'), findsOneWidget);
    await tester.tap(find.byType(PdfExportButton));
    await tester.pumpAndSettle();

    expect(exported, isNotNull);
    expect(exportedName, 'report.pdf');
    expect(find.text('PDF তৈরি হয়েছে'), findsOneWidget);
  });
}
