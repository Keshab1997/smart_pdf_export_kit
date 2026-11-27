# smart_pdf_export_kit

Pure-Dart, **Bangla & `₹`/`৳` crash-safe PDF generator** for Flutter — ready-made **Ledger/Khata Reports**, **POS Receipts/Invoices**, and **Multi-Page Scanned Documents** with Material 3 EN + বাংলা UI.

## Features

- **Zero Native Plugins**: Built on pure-Dart `pdf`, works across Android, iOS, Web, Desktop, and `flutter test`.
- **Never Crashes on `₹`, `৳`, or বাংলা**: `PdfFontPack` supports custom Unicode/Bangla TTF fonts (`PdfFontPack.fromAssets(...)`) and automatically guards `₹`/`৳`/Bangla digits when using the default built-in font.
- **3 Ready-Made Templates**: `buildLedgerReport`, `buildReceipt`, and `buildScannedDocument`.
- **Drop-In `PdfExportButton`**: Material 3 button with EN/বাংলা labels and loading state.

## Install

```yaml
dependencies:
  smart_pdf_export_kit:
    git:
      url: https://github.com/Keshab1997/smart_pdf_export_kit.git
```

## License

MIT © Keshab Sarkar
